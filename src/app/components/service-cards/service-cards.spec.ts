import { ComponentFixture, TestBed } from '@angular/core/testing';
import { provideNoopAnimations } from '@angular/platform-browser/animations';

import { ServiceCards } from './service-cards';

describe('ServiceCards', () => {
  let component: ServiceCards;
  let fixture: ComponentFixture<ServiceCards>;

  beforeEach(async () => {
    await TestBed.configureTestingModule({
      imports: [ServiceCards],
      providers: [provideNoopAnimations()],
    }).compileComponents();

    fixture = TestBed.createComponent(ServiceCards);
    component = fixture.componentInstance;
    fixture.detectChanges();
  });

  it('should create', () => {
    expect(component).toBeTruthy();
  });
});
