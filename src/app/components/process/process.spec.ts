import { ComponentFixture, TestBed } from '@angular/core/testing';

import { Process } from './process';

describe('Process', () => {
  let component: Process;
  let fixture: ComponentFixture<Process>;

  beforeEach(async () => {
    await TestBed.configureTestingModule({
      imports: [Process],
    }).compileComponents();

    fixture = TestBed.createComponent(Process);
    component = fixture.componentInstance;
    await fixture.whenStable();
  });

  it('should create', () => {
    expect(component).toBeTruthy();
  });

  it('should render the discount opportunity', () => {
    const compiled = fixture.nativeElement as HTMLElement;
    expect(compiled.textContent).toContain('Kedvezményes lehetőség');
    expect(compiled.textContent).toContain(
      'kedvezményes, online konzultációs lehetőséget biztosítok',
    );
  });

  it('should render the standard pricing before the discount opportunity', () => {
    const compiled = fixture.nativeElement as HTMLElement;
    expect(compiled.textContent).toContain('Díjazás');
    expect(compiled.textContent).toContain('25 000 Ft');
    expect(compiled.textContent).not.toContain('20 000 Ft');
  });
});
