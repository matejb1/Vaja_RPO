import {Routes } from '@angular/router';
import { authGuard } from './core/guards/auth-guard';

export const routes: Routes = [
    {
        path:'',
        loadComponent: () => import('./pages/home-page/home-page').then(m => m.HomePage),
    },
    {
        path: 'products',
        loadComponent: () => import('./pages/products-page/products-page').then(m => m.ProductsPage),
    },
    {
        path: 'products/:itemId',
        loadComponent: () => import('./pages/product-details-page/product-details-page').then(m => m.ProductDetailsPage),
    },
    {
        path: 'shops',
        loadComponent: () => import('./pages/shops-page/shops-page').then(m => m.ShopsPage),
    },
    {
        path: 'contact',
        loadComponent: () => import('./pages/contact-page/contact-page').then(m => m.ContactPage),
    },
    {
        path: 'cart',
        loadComponent: () => import('./pages/cart-page/cart-page').then(m => m.CartPage),
    },
    {
        path: 'checkout',
        loadComponent: () => import('./pages/checkout-page/checkout-page').then(m => m.CheckoutPage),
    },
    {
        path: 'shops/:shopId/notifications',
        loadComponent: () => import('./pages/notifications-page/notifications-page').then(m => m.NotificationsPage),
    },
    {
        path: 'orders',
        loadComponent: () => import('./pages/orders-page/orders-page').then(m => m.OrdersPage),
        canActivate: [authGuard],
    },
    {
        path: 'terms',
        loadComponent: () => import('./pages/terms-page/terms-page').then(m => m.TermsPage),
    },
    {
        path: '**',
        redirectTo: '',
    }
];
