import reducer from './settings';
import { ASYNC_START, SETTINGS_SAVED, SETTINGS_PAGE_UNLOADED } from '../constants/actionTypes';

describe('settings reducer', () => {
  it('marks a request as in progress', () => {
    expect(reducer({ errors: null }, { type: ASYNC_START })).toEqual({ errors: null, inProgress: true });
  });

  it('clears errors after settings are saved', () => {
    expect(reducer({ inProgress: true, errors: { email: ['invalid'] } }, {
      type: SETTINGS_SAVED, error: false, payload: {}
    })).toEqual({ inProgress: false, errors: null });
  });

  it('retains validation errors from an unsuccessful save', () => {
    const errors = { email: ['is invalid'] };
    expect(reducer({ inProgress: true }, { type: SETTINGS_SAVED, error: true, payload: { errors } }))
      .toEqual({ inProgress: false, errors });
  });

  it('resets the page state on unload', () => {
    expect(reducer({ inProgress: true, errors: { email: ['invalid'] } }, { type: SETTINGS_PAGE_UNLOADED }))
      .toEqual({});
  });
});
