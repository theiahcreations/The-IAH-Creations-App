# Contributing to The IAH Creations App

Thank you for your interest in The IAH Creations App! 

## Important Notice

This is a **proprietary commercial project** owned by The IAH Creations. 

### Current Status
- **Public Contributions**: Not accepted at this time
- **Access**: Restricted to authorized team members only
- **License**: Proprietary (see LICENSE file)

## For Team Members

If you are an authorized team member, please follow these guidelines:

### Development Setup

1. **Prerequisites**
   - Flutter SDK 3.10+
   - Dart SDK 3.0+
   - Firebase account access
   - Development environment setup

2. **Getting Started**
   ```bash
   git clone [repository-url]
   cd iah-creations-app
   flutter pub get
   ```

3. **Branch Strategy**
   - `main`: Production-ready code
   - `develop`: Integration branch
   - `feature/*`: Feature development
   - `hotfix/*`: Critical fixes

### Code Standards

#### Dart/Flutter Guidelines
- Follow [Effective Dart](https://dart.dev/guides/language/effective-dart) guidelines
- Use `flutter analyze` to check code quality
- Maintain 80% test coverage minimum
- Use meaningful variable and function names
- Add documentation for public APIs

#### File Structure
```
lib/
├── main.dart
├── models/          # Data models
├── screens/         # UI screens
├── widgets/         # Reusable widgets
├── services/        # Business logic
├── utils/           # Utilities
└── constants/       # App constants
```

#### Naming Conventions
- **Files**: `snake_case.dart`
- **Classes**: `PascalCase`
- **Variables/Functions**: `camelCase`
- **Constants**: `SCREAMING_SNAKE_CASE`

### Commit Guidelines

#### Commit Message Format
```
type(scope): description

[optional body]

[optional footer]
```

#### Types
- `feat`: New feature
- `fix`: Bug fix
- `docs`: Documentation changes
- `style`: Code style changes
- `refactor`: Code refactoring
- `test`: Test additions/modifications
- `chore`: Build process or auxiliary tool changes

#### Examples
```bash
feat(auth): add Google sign-in integration
fix(ui): resolve navigation bar overflow issue
docs(readme): update installation instructions
```

### Pull Request Process

1. **Create Feature Branch**
   ```bash
   git checkout -b feature/your-feature-name
   ```

2. **Development**
   - Write clean, documented code
   - Add appropriate tests
   - Ensure all tests pass
   - Run `flutter analyze`

3. **Pre-submission Checklist**
   - [ ] Code follows style guidelines
   - [ ] Tests added/updated and passing
   - [ ] Documentation updated
   - [ ] No breaking changes (or documented)
   - [ ] Performance impact considered

4. **Submit Pull Request**
   - Clear title and description
   - Link related issues
   - Add screenshots for UI changes
   - Request appropriate reviewers

### Testing

#### Running Tests
```bash
# All tests
flutter test

# Specific test file
flutter test test/widget_test.dart

# With coverage
flutter test --coverage
```

#### Test Types
- **Unit Tests**: Business logic testing
- **Widget Tests**: UI component testing
- **Integration Tests**: End-to-end testing

### Security Guidelines

- Never commit API keys or secrets
- Use environment variables for sensitive data
- Follow Firebase security best practices
- Implement proper input validation
- Use HTTPS for all network requests

### Performance Guidelines

- Optimize widget rebuilds
- Use `const` constructors where possible
- Implement proper state management
- Monitor memory usage
- Profile performance regularly

### Documentation

- Update README for new features
- Document public APIs
- Add inline comments for complex logic
- Update CHANGELOG for releases

## Contact

For questions or access requests:
- **Email**: theiahcreations@gmail.com
- **Team Lead**: [Team Lead Name]

## Legal

By contributing to this project, you agree that:
1. Your contributions become property of The IAH Creations
2. You have the right to contribute the code
3. Your contributions may be used commercially
4. You will not disclose proprietary information

---

**The IAH Creations Development Team**