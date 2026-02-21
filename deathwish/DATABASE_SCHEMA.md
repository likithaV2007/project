# DeathWish App - Complete Database Schema Design

## Database Technology: Hive (Local NoSQL) + Firebase (Cloud Sync)

---

## 📊 CORE TABLES/BOXES

### 1. **users** (Box: TypeId 10)
Stores user profile and authentication data

| Field | Type | Description | Required |
|-------|------|-------------|----------|
| id | String (UUID) | Primary key | ✓ |
| email | String | User email | ✓ |
| displayName | String | User's display name | ✓ |
| photoUrl | String? | Profile picture URL | |
| isPro | bool | Pro subscription status | ✓ |
| proExpiryDate | DateTime? | Pro subscription expiry | |
| createdAt | DateTime | Account creation date | ✓ |
| lastLoginAt | DateTime | Last login timestamp | ✓ |
| firebaseUid | String | Firebase auth UID | ✓ |

---

### 2. **tasks** (Box: TypeId 1) ✅ Already Created
Main task/wish entity for all list types

| Field | Type | Description | Required |
|-------|------|-------------|----------|
| id | String (UUID) | Primary key | ✓ |
| userId | String | Owner user ID | ✓ |
| title | String | Task title | ✓ |
| taskType | TaskType enum | death_wish, bucket_list, goal, todo | ✓ |
| isCompleted | bool | Completion status | ✓ |
| isImportant | bool | Star/favorite status | ✓ |
| isInMyDay | bool | Added to My Day | ✓ |
| createdAt | DateTime | Creation timestamp | ✓ |
| updatedAt | DateTime | Last update timestamp | ✓ |
| completedAt | DateTime? | Completion timestamp | |
| dueDate | DateTime? | Due date | |
| reminderAt | DateTime? | Reminder time | |
| repeatType | RepeatType enum | none, daily, weekly, monthly | ✓ |
| notes | String | Task notes | ✓ |
| progress | double | Progress 0.0-1.0 (for goals) | ✓ |
| priority | Priority enum | high, medium, low (for todos) | |
| steps | List<SubTask> | Subtasks list | ✓ |
| attachments | List<TaskAttachment> | File attachments | ✓ |
| isNested | bool | Has nested sub-goals/tasks | ✓ |
| parentTaskId | String? | Parent task ID (for nested) | |
| sortOrder | int | Display order | ✓ |
| isDeleted | bool | Soft delete flag | ✓ |

---

### 3. **subtasks** (Box: TypeId 2) ✅ Already Created
Subtasks/steps for main tasks

| Field | Type | Description | Required |
|-------|------|-------------|----------|
| id | String (UUID) | Primary key | ✓ |
| taskId | String | Parent task ID | ✓ |
| title | String | Subtask title | ✓ |
| isCompleted | bool | Completion status | ✓ |
| createdAt | DateTime | Creation timestamp | ✓ |
| sortOrder | int | Display order | ✓ |

---

### 4. **task_attachments** (Box: TypeId 3) ✅ Already Created
File attachments for tasks

| Field | Type | Description | Required |
|-------|------|-------------|----------|
| id | String (UUID) | Primary key | ✓ |
| taskId | String | Parent task ID | ✓ |
| filePath | String | Local file path | ✓ |
| fileName | String | Original file name | ✓ |
| fileType | String | File extension | ✓ |
| fileSize | int | File size in bytes | ✓ |
| uploadedAt | DateTime | Upload timestamp | ✓ |
| cloudUrl | String? | Cloud storage URL | |

---

### 5. **shared_wishes** (Box: TypeId 11)
Tracks wishes shared with user

| Field | Type | Description | Required |
|-------|------|-------------|----------|
| id | String (UUID) | Primary key | ✓ |
| senderUserId | String | Sender's user ID | ✓ |
| senderName | String | Sender's display name | ✓ |
| senderEmail | String | Sender's email | ✓ |
| receiverUserId | String | Receiver's user ID | ✓ |
| sharedAt | DateTime | Share timestamp | ✓ |
| isNew | bool | Unread status | ✓ |
| shareType | String | death_wish, bucket_list, etc | ✓ |
| wishes | List<SharedWishItem> | List of shared wishes | ✓ |
| message | String? | Optional message | |

---

### 6. **shared_wish_items** (Box: TypeId 12)
Individual wishes in a shared collection

| Field | Type | Description | Required |
|-------|------|-------------|----------|
| id | String (UUID) | Primary key | ✓ |
| sharedWishId | String | Parent shared wish ID | ✓ |
| text | String | Wish text | ✓ |
| isCompleted | bool | Completion status | ✓ |
| isFavorite | bool | Favorite status | ✓ |
| sortOrder | int | Display order | ✓ |

---

### 7. **trusted_people** (Box: TypeId 13)
People who can access user's death wishes

| Field | Type | Description | Required |
|-------|------|-------------|----------|
| id | String (UUID) | Primary key | ✓ |
| userId | String | Owner user ID | ✓ |
| email | String | Trusted person's email | ✓ |
| name | String? | Trusted person's name | |
| addedAt | DateTime | When added | ✓ |
| accessLevel | AccessLevel enum | view_only, can_edit | ✓ |
| isActive | bool | Active status | ✓ |
| lastAccessedAt | DateTime? | Last access time | |

---

### 8. **notifications** (Box: TypeId 14)
Scheduled notification records

| Field | Type | Description | Required |
|-------|------|-------------|----------|
| id | String (UUID) | Primary key | ✓ |
| taskId | String | Related task ID | ✓ |
| userId | String | User ID | ✓ |
| scheduledAt | DateTime | When to trigger | ✓ |
| title | String | Notification title | ✓ |
| body | String | Notification body | ✓ |
| isDelivered | bool | Delivery status | ✓ |
| deliveredAt | DateTime? | Delivery timestamp | |
| notificationId | int | System notification ID | ✓ |

---

### 9. **categories** (Box: TypeId 15)
Custom categories for organizing tasks (Pro feature)

| Field | Type | Description | Required |
|-------|------|-------------|----------|
| id | String (UUID) | Primary key | ✓ |
| userId | String | Owner user ID | ✓ |
| name | String | Category name | ✓ |
| color | String | Hex color code | ✓ |
| icon | String | Icon name | ✓ |
| taskType | TaskType enum | Which list type | ✓ |
| createdAt | DateTime | Creation timestamp | ✓ |
| sortOrder | int | Display order | ✓ |

---

### 10. **task_categories** (Box: TypeId 16)
Many-to-many relationship between tasks and categories

| Field | Type | Description | Required |
|-------|------|-------------|----------|
| id | String (UUID) | Primary key | ✓ |
| taskId | String | Task ID | ✓ |
| categoryId | String | Category ID | ✓ |
| assignedAt | DateTime | Assignment timestamp | ✓ |

---

### 11. **friends** (Box: TypeId 17)
Friend connections for sharing

| Field | Type | Description | Required |
|-------|------|-------------|----------|
| id | String (UUID) | Primary key | ✓ |
| userId | String | User ID | ✓ |
| friendUserId | String | Friend's user ID | ✓ |
| friendName | String | Friend's display name | ✓ |
| friendEmail | String | Friend's email | ✓ |
| friendPhotoUrl | String? | Friend's photo | |
| status | FriendStatus enum | pending, accepted, blocked | ✓ |
| addedAt | DateTime | When added | ✓ |
| acceptedAt | DateTime? | When accepted | |

---

### 12. **app_settings** (Box: TypeId 18)
User preferences and settings

| Field | Type | Description | Required |
|-------|------|-------------|----------|
| id | String (UUID) | Primary key | ✓ |
| userId | String | User ID | ✓ |
| theme | String | light, dark, system | ✓ |
| notificationsEnabled | bool | Global notifications | ✓ |
| soundEnabled | bool | Notification sounds | ✓ |
| vibrationEnabled | bool | Notification vibration | ✓ |
| defaultReminderTime | String | HH:mm format | ✓ |
| autoBackup | bool | Auto cloud backup | ✓ |
| lastBackupAt | DateTime? | Last backup time | |
| language | String | App language code | ✓ |

---

### 13. **sync_queue** (Box: TypeId 19)
Pending sync operations for offline support

| Field | Type | Description | Required |
|-------|------|-------------|----------|
| id | String (UUID) | Primary key | ✓ |
| userId | String | User ID | ✓ |
| entityType | String | tasks, subtasks, etc | ✓ |
| entityId | String | Entity ID | ✓ |
| operation | SyncOperation enum | create, update, delete | ✓ |
| data | String (JSON) | Serialized entity data | ✓ |
| createdAt | DateTime | Queue timestamp | ✓ |
| attempts | int | Retry attempts | ✓ |
| lastAttemptAt | DateTime? | Last retry time | |
| error | String? | Last error message | |

---

## 🔧 ENUMS

```dart
enum TaskType { death_wish, bucket_list, goal, todo }
enum RepeatType { none, daily, weekly, monthly }
enum Priority { high, medium, low }
enum AccessLevel { view_only, can_edit }
enum FriendStatus { pending, accepted, blocked }
enum SyncOperation { create, update, delete }
```

---

## 📈 INDEXES (For Query Optimization)

### Hive Indexes:
- tasks: userId, taskType, isCompleted, dueDate, isInMyDay
- subtasks: taskId
- task_attachments: taskId
- shared_wishes: receiverUserId, isNew
- trusted_people: userId, email
- notifications: userId, scheduledAt, isDelivered
- friends: userId, friendUserId, status

---

## 🔄 RELATIONSHIPS

```
users (1) ----< (M) tasks
tasks (1) ----< (M) subtasks
tasks (1) ----< (M) task_attachments
tasks (M) ----< (M) categories (via task_categories)
users (1) ----< (M) trusted_people
users (1) ----< (M) shared_wishes
users (1) ----< (M) friends
users (1) ----< (M) notifications
users (1) ----< (1) app_settings
```

---

## 💾 STORAGE ESTIMATES

| Box | Avg Size/Record | Max Records (Free) | Max Records (Pro) |
|-----|----------------|-------------------|-------------------|
| tasks | 2 KB | 100 | Unlimited |
| subtasks | 0.5 KB | 500 | Unlimited |
| task_attachments | 1 KB | 50 | Unlimited |
| shared_wishes | 5 KB | 50 | Unlimited |
| trusted_people | 0.5 KB | 5 | Unlimited |
| notifications | 0.5 KB | 1000 | Unlimited |

---

## 🔐 SECURITY RULES (Firebase)

```javascript
// Only authenticated users can access their own data
match /users/{userId} {
  allow read, write: if request.auth.uid == userId;
}

match /tasks/{taskId} {
  allow read, write: if request.auth.uid == resource.data.userId;
}

// Trusted people can read death wishes
match /tasks/{taskId} {
  allow read: if exists(/databases/$(database)/documents/trusted_people/$(request.auth.uid));
}
```

---

## 🚀 MIGRATION STRATEGY

### Phase 1: Local Storage (Current)
- Implement all Hive boxes
- Generate adapters
- Test CRUD operations

### Phase 2: Firebase Integration
- Add Firebase Firestore
- Implement sync service
- Handle offline/online transitions

### Phase 3: Real-time Sync
- Add listeners for real-time updates
- Implement conflict resolution
- Add sync status indicators

---

## 📝 NOTES

1. **Soft Deletes**: Use `isDeleted` flag instead of hard deletes for data recovery
2. **Timestamps**: Always store in UTC, convert to local for display
3. **UUIDs**: Use uuid package for consistent ID generation
4. **Cascading**: When deleting a task, also delete subtasks, attachments, and notifications
5. **Backup**: Implement periodic JSON export for user data backup
6. **Privacy**: Death wishes are private by default, only accessible to trusted people
7. **Limits**: Free users have limits, Pro users get unlimited access
