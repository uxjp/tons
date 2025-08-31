# FitShare MVP - Implementation Plan

## MVP Scope: Workout Recording Core

**Goal**: Create a functional workout recording system that captures all essential workout data.

## Implementation Phases

### Phase 1: Core Recording (Week 1-2)
1. **Database setup**: Create all schemas and migrations
2. **Single user setup**: Skip auth, assume single user
3. **Workout creation**: Start/end workout functionality
4. **Exercise selection**: Basic exercise picker
5. **Set logging**: Weight/reps input and save

### Phase 2: Enhanced UX (Week 3)
1. **Real-time updates**: LiveView for immediate feedback
2. **Exercise search**: Filter and search exercises
3. **Mobile optimization**: Touch-friendly interface
4. **Workout history**: Infinite scroll list of previous workouts
5. **Workout editing**: Edit workouts during session and after completion

### Phase 3: Polish & Features (Week 4)
1. **Auto-save**: Prevent data loss during workout logging
2. **Time editing**: Edit workout start/end times (during and after workout)
3. **Set editing**: Modify/delete sets (during and after workout)
4. **UI improvements**: Better visual design and user experience

## Data Models

### Core Entities

```
User (Single User - Skip for now)
├── Will be added later when multi-user needed

Exercise
├── id (UUID)
├── name (string) - "Bench Press", "Squat", etc.
├── category (string) - "Chest", "Legs", "Back", etc.
├── muscle_groups (array) - ["chest", "triceps", "shoulders"]
├── description (text, optional)

Workout
├── id (UUID)
├── name (string, optional) - "Push Day", "Leg Blast"
├── location (string) - "Gold's Gym Downtown", "Home Garage"
├── started_at (datetime) - When workout began
├── ended_at (datetime) - When workout finished
├── notes (text, optional)
├── created_at/updated_at (datetime)

WorkoutSet
├── id (UUID)
├── workout_id (foreign key)
├── exercise_id (foreign key)
├── set_number (integer) - 1, 2, 3, etc.
├── reps (integer) - Number of repetitions
├── weight_kg (decimal) - Weight used
├── rest_seconds (integer, optional) - Rest between sets
├── completed_at (datetime) - When this set was completed
├── notes (string, optional) - "Easy", "Form felt off", etc.
```

## Updated Set Schema

```elixir
Set
├── id (UUID)
├── workout_id (foreign key)
├── exercise_id (foreign key)
├── set_number (integer)
├── reps (integer)
├── weight_kg (decimal)
├── effort (enum) - :easy, :moderate, :hard, :failure, :rpe_6, :rpe_7, :rpe_8, :rpe_9, :rpe_10
├── status (enum) - :completed, :failed, :partial, :skipped
├── form (enum) - :good_form, :poor_form, :personal_record, :warmup
├── physical_state (enum) - :fresh, :fatigued, :pumped, :tight
├── rest_seconds (integer, optional)
├── completed_at (datetime)
├── notes (string, optional)
```

## The Four Status Categories:

### **1. Effort** (How hard was it?)
- `easy` - Could have done many more reps
- `moderate` - Had a few reps left in the tank  
- `hard` - Close to failure, maybe 1-2 reps left
- `failure` - Couldn't complete the intended reps
- `rpe_6` through `rpe_10` - Rate of Perceived Exertion scale

### **2. Status** (Did you complete it?)
- `completed` - Finished as planned
- `failed` - Couldn't complete the reps/weight
- `partial` - Did some reps but stopped early
- `skipped` - Planned but didn't do the set

### **3. Form** (How was your technique?)
- `good_form` - Technique felt solid
- `poor_form` - Form broke down
- `personal_record` - New PR!
- `warmup` - Warmup set

### **4. Physical State** (How did your body feel?)
- `fresh` - Felt strong and energized
- `fatigued` - Felt tired/worn out
- `pumped` - Great muscle pump
- `tight` - Muscles felt tight/restricted

This gives you rich data to track your training quality while keeping each category focused and clear. All four fields would be optional, so users can track as much or as little detail as they want.

Does this structure look good to you?

## MVP User Flow

### 1. Start Workout
- User clicks "New Workout"
- System records `started_at` timestamp
- Optional: Add workout name and location
- Workout status: "In Progress"

### 2. Add Exercise
- Search/select from exercise database
- Exercise added to current workout
- Ready to log first set

### 3. Log Sets
- For each set, record:
  - Weight used
  - Reps completed
  - System auto-records `completed_at` timestamp
- Optional: Add rest timer between sets
- Optional: Add set notes

### 4. Finish Workout
- User clicks "End Workout"
- System records `ended_at` timestamp
- Show workout summary
- Save workout

## Key Functionality Requirements

### Workout Session Management
- **Active workout state**: Track if user has workout in progress
- **Auto-save**: Save data as user logs (don't lose data on browser close)
- **Resume capability**: If user closes app mid-workout, can resume
- **Duration calculation**: Automatic workout length calculation

### Exercise Management
- **Exercise library**: Pre-populated with common exercises
- **Search functionality**: Quick exercise lookup
- **Recent exercises**: Show user's most used exercises first
- **Custom exercises**: Allow users to add new exercises

### Set Logging Interface
- **Quick entry**: Fast weight/reps input
- **Previous set reference**: Show last weight/reps used
- **Progressive suggestion**: Suggest weight increases based on history
- **Set completion**: Clear visual feedback when set is logged

### Workout Editing Capabilities
- **During workout**: Edit current workout details, modify/delete sets, adjust timing
- **After completion**: Full editing access to finished workouts
- **Time editing**: Modify workout start_at and ended_at timestamps (live or historical)
- **Set modifications**: Change weight, reps, add/remove sets from any workout
- **Exercise changes**: Add new exercises or remove exercises from workouts
- **Location/notes**: Update workout location and notes anytime

### Workout History & Browsing
- **Chronological list**: Display workouts in reverse chronological order (newest first)
- **Infinite scroll**: Load more workouts as user scrolls down
- **Workout tiles**: Each workout shows date, name, duration, key exercises
- **Time editing**: Allow editing of workout start_at and ended_at timestamps
- **Duration calculation**: Auto-calculate duration from start/end times
- **Quick access**: Click on any workout tile to view full workout details

### Data Validation
- **Required fields**: Weight and reps must be provided
- **Reasonable limits**: Weight 0-1000kg, reps 1-100
- **Time validation**: End time must be after start time (when editing times)
- **Duplicate prevention**: Prevent accidental duplicate sets

## Success Criteria for MVP

- [ ] User can start a new workout
- [ ] User can select exercises from library
- [ ] User can log multiple sets with weight/reps
- [ ] System records all timestamps (start, end, set completion)
- [ ] User can add location to workout
- [ ] User can end workout and see summary
- [ ] **User can edit workout details DURING active workout session**
- [ ] **User can edit any workout details AFTER workout is completed**
- [ ] **User can modify workout start/end times both during and after workout**
- [ ] **User can browse workout history in chronological order**
- [ ] **Workout list shows key info (date, duration, exercises) in tiles**
- [ ] All data persists correctly in database
- [ ] Interface works smoothly on mobile devices

## Database Seed Data

### Initial Exercise Library
```
Chest: Bench Press, Incline Press, Dips, Push-ups
Back: Pull-ups, Rows, Lat Pulldowns, Deadlifts
Legs: Squats, Leg Press, Lunges, Calf Raises
Shoulders: Overhead Press, Lateral Raises, Face Pulls
Arms: Bicep Curls, Tricep Extensions, Close-Grip Press
Core: Planks, Crunches, Russian Twists, Dead Bugs
```

## Development Notes

### Key Phoenix LiveView Components
- `WorkoutSessionLive`: Main workout logging interface
- `ExercisePickerLive`: Exercise selection modal
- `SetLoggerLive`: Individual set input component
- `WorkoutSummaryLive`: Post-workout review

### Critical Features for User Experience
- **Fast data entry**: Minimize taps/clicks to log sets
- **Visual feedback**: Clear indication of what's been logged
- **Error prevention**: Validate input before saving
- **Offline capability**: Consider PWA features for gym use

This MVP focuses purely on accurate data capture - the foundation for all future social and analytics features.

## Implementation Details

### Phase 1 Progress - Set Schema Implementation

#### ✅ Completed Steps:

**1. Set Schema Creation**
- Generated base schema: `mix phx.gen.schema Set sets set_number:integer reps:integer weight_kg:decimal rest_seconds:integer completed_at:naive_datetime notes:string`
- Added four status enum fields to track workout quality:
  - `effort`: :easy, :moderate, :hard, :failure, :rpe_6, :rpe_7, :rpe_8, :rpe_9, :rpe_10
  - `status`: :complete, :failed, :partial, :skipped  
  - `form`: :good, :poor, :average, :perfect
  - `physical_state`: :fresh, :fatigued, :pumped, :tight

**2. Database Schema (lib/tons/set.ex)**
```elixir
defmodule Tons.Set do
  use Ecto.Schema
  import Ecto.Changeset

  schema "sets" do
    field :set_number, :integer
    field :reps, :integer
    field :weight_kg, :decimal
    field :rest_seconds, :integer
    field :completed_at, :naive_datetime
    field :notes, :string

    field :effort, Ecto.Enum, values: [:easy, :moderate, :hard, :failure, :rpe_6, :rpe_7, :rpe_8, :rpe_9, :rpe_10]
    field :status, Ecto.Enum, values: [:complete, :failed, :partial, :skipped]
    field :form, Ecto.Enum, values: [:good, :poor, :average, :perfect]
    field :physical_state, Ecto.Enum, values: [:fresh, :fatigued, :pumped, :tight]

    timestamps(type: :utc_datetime)
  end

  def changeset(set, attrs) do
    set
    |> cast(attrs, [:set_number, :reps, :weight_kg, :rest_seconds, :completed_at, :notes,
                    :effort, :status, :form, :physical_state])
    |> validate_required([:set_number, :reps, :weight_kg])
    |> validate_number(:set_number, greater_than: 0, less_than: 100)
    |> validate_number(:reps, greater_than: 0, less_than: 1000)
    |> validate_number(:weight_kg, greater_than: 0, less_than: 3000)
    |> validate_number(:rest_seconds, greater_than_or_equal_to: 0, less_than: 30000)
  end
end
```

**3. Database Migration**
- Created migration file: `priv/repo/migrations/*_create_sets.exs`
- Added enum fields as string columns in database
- Run migration: `mix ecto.migrate`

**4. Testing & Database Access**
- Tested schema in IEx: `iex -S mix`
- Validated data insertion with enum values
- Database connection via Docker: `docker run -it --rm --network host -e PGPASSWORD=postgres postgres:15 psql -h localhost -p 5432 -U postgres -d tons_dev`

#### 🔄 Next Steps for Phase 1:

**1. Create Exercise Schema**
```bash
mix phx.gen.schema Exercise exercises name:string category:string muscle_groups:array description:text
```

**2. Create Workout Schema**  
```bash
mix phx.gen.schema Workout workouts name:string location:string started_at:naive_datetime ended_at:naive_datetime notes:text
```

**3. Add Foreign Key Relationships**
- Link Set to Workout and Exercise via foreign keys
- Update Set schema with `belongs_to` associations

**4. Create Exercise Seed Data**
- Populate exercise library with initial data
- Update `priv/repo/seeds.exs`

**5. Basic LiveView Implementation**
- Create workout session interface
- Implement set logging functionality

#### Database Commands:

**Start Database:**
```bash
docker-compose up -d postgres
```

**Connect to Database:**
```bash
docker run -it --rm --network host -e PGPASSWORD=postgres postgres:15 psql -h localhost -p 5432 -U postgres -d tons_dev
```

**Check Data:**
```sql
\d sets
SELECT * FROM sets;
```
