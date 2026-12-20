import { Component, inject, signal } from '@angular/core';
import { FormBuilder, ReactiveFormsModule, Validators } from '@angular/forms';
import { TranslatePipe } from '@ngx-translate/core';

// something@something.tld (Validators.email alone also accepts "a@b")
const EMAIL_PATTERN = /^[^\s@]+@[^\s@]+\.[^\s@]{2,}$/;
// at least one non-space character (so "   " counts as empty)
const NOT_BLANK = /\S/;

@Component({
  imports: [TranslatePipe, ReactiveFormsModule],
  selector: 'app-contact-page',
  styleUrl: './contact-page.css',
  templateUrl: './contact-page.html',
})
export class ContactPage {
  private readonly fb = inject(FormBuilder);

  readonly form = this.fb.nonNullable.group({
    subject: ['', [Validators.required, Validators.pattern(NOT_BLANK)]],
    email: ['', [Validators.required, Validators.email, Validators.pattern(EMAIL_PATTERN)]],
    message: ['', [Validators.required, Validators.pattern(NOT_BLANK)]],
  });

  readonly submitted = signal(false);

  // mock: nothing is sent to the backend
  onSubmit(): void {
    if (this.form.invalid) {
      return;
    }
    this.submitted.set(true);
    this.form.reset();
  }
}