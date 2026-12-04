import { Service, signal } from '@angular/core';
import { RuleViolationException } from './rule-violation-exception.model';

export interface ErrorNotification {
  id: number;
  error: RuleViolationException;
}

const DISPLAY_TIME_MS = 10_000;
const MAX_VISIBLE = 3;

@Service()
export class RuleViolationExceptionService {
  private nextId = 0;
  private notifications = signal<ErrorNotification[]>([]);
  private timedIds = new Set<number>();

  getVisibleNotifications(): ErrorNotification[] {
    return this.notifications().slice(0, MAX_VISIBLE);
  }

  show(error: RuleViolationException): void {
    this.notifications.update(list => [...list, { id: this.nextId++, error }]);
    this.startTimersForVisible();
  }

  hide(id: number): void {
    this.timedIds.delete(id);
    this.notifications.update(list => list.filter(notification => notification.id !== id));
    this.startTimersForVisible();
  }

  // Starts the 10 s timer only for notifications that are on screen and have no timer yet
  private startTimersForVisible(): void {
    for (const notification of this.getVisibleNotifications()) {
      if (!this.timedIds.has(notification.id)) {
        this.timedIds.add(notification.id);
        setTimeout(() => this.hide(notification.id), DISPLAY_TIME_MS);
      }
    }
  }
}