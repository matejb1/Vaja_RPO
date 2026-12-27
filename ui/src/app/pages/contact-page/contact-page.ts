import { Component, signal } from '@angular/core';
import { form, FormField, pattern, required } from '@angular/forms/signals';
import { TranslatePipe } from '@ngx-translate/core';

const EMAIL_PATTERN = /^[^\s@]+@[^\s@]+\.[^\s@]{2,}$/;
const NOT_BLANK = /\S/;

@Component({
  imports: [TranslatePipe, FormField],
  selector: 'app-contact-page',
  styleUrl: './contact-page.css',
  templateUrl: './contact-page.html',
})
export class ContactPage {
  private readonly model = signal({ subject: '', email: '', message: '' });

  readonly contactForm = form(this.model, (p) => {
    required(p.subject, { message: 'contactPage.errors.subjectRequired' });
    pattern(p.subject, NOT_BLANK, { message: 'contactPage.errors.subjectRequired' });
    required(p.email, { message: 'contactPage.errors.emailRequired' });
    pattern(p.email, EMAIL_PATTERN, { message: 'contactPage.errors.emailInvalid' });
    required(p.message, { message: 'contactPage.errors.messageRequired' });
    pattern(p.message, NOT_BLANK, { message: 'contactPage.errors.messageRequired' });
  });

  readonly submitted = signal(false);

  // mock: nothing is sent to the backend
  onSubmit(event: Event): void {
    event.preventDefault();
    if (this.contactForm().invalid()) {
      return;
    }
    this.submitted.set(true);
    this.model.set({ subject: '', email: '', message: '' });
    this.contactForm().reset();
  }
}