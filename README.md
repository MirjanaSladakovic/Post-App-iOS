# Posts App

Simple iOS app that fetches posts from JSONPlaceholder API and displays them in a list.

## What it does

- Fetches posts from https://jsonplaceholder.typicode.com/posts
- Shows only posts with ID less than 50
- Pull to refresh functionality
- Error handling with retry option

## Structure

```
Posts App/
├── Models/
│   └── Post.swift
├── Services/
│   └── APIService.swift
├── ViewModels/
│   └── PostListViewModel.swift
└── Views/
    ├── PostListView.swift
    └── PostRowView.swift
```

## How to run

1. Open Posts App.xcodeproj in Xcode
2. Build and run

Requires iOS 15.0+ and Xcode 13.0+

