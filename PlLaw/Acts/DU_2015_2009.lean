import PlLaw.Basic

set_option maxRecDepth 1000000

/-! DU/2015/2009: Rozporządzenie Rady Ministrów z dnia 30 listopada 2015 r. w sprawie sposobu i metodologii prowadzenia i aktualizacji krajowego rejestru urzędowego podmiotów gospodarki narodowej, wzorów wniosków, ankiet i zaświadczeń (wygenerowane przez tools/gen_lean.py, nie edytuj) -/

namespace PlLaw.Acts.DU_2015_2009
open PlLaw

def act : Act where
  eli := "DU/2015/2009"
  title := "Rozporządzenie Rady Ministrów z dnia 30 listopada 2015 r. w sprawie sposobu i metodologii prowadzenia i aktualizacji krajowego rejestru urzędowego podmiotów gospodarki narodowej, wzorów wniosków, ankiet i zaświadczeń"
  addrs := #["ust. 1", "ust. 10", "ust. 10 pkt 1", "ust. 10 pkt 2", "ust. 10 pkt 3", "ust. 10 pkt 4", "ust. 10 pkt 5", "ust. 10 pkt 5 lit. a", "ust. 10 pkt 5 lit. b", "ust. 10 pkt 5 lit. c", "ust. 10 pkt 5 lit. d", "ust. 10 pkt 5 lit. e", "ust. 11", "ust. 12", "ust. 12 pkt 1", "ust. 12 pkt 1 lit. a", "ust. 12 pkt 1 lit. b", "ust. 12 pkt 1 lit. c", "ust. 12 pkt 1 lit. d", "ust. 12 pkt 1 lit. e", "ust. 12 pkt 1 lit. f", "ust. 12 pkt 1 lit. g", "ust. 12 pkt 1 lit. h", "ust. 12 pkt 2", "ust. 12 pkt 3", "ust. 13", "ust. 14", "ust. 15", "ust. 2", "ust. 2 pkt 1", "ust. 2 pkt 10", "ust. 2 pkt 10 lit. a", "ust. 2 pkt 10 lit. b", "ust. 2 pkt 10 lit. c", "ust. 2 pkt 11", "ust. 2 pkt 2", "ust. 2 pkt 3", "ust. 2 pkt 4", "ust. 2 pkt 4 lit. a", "ust. 2 pkt 4 lit. b", "ust. 2 pkt 5", "ust. 2 pkt 6", "ust. 2 pkt 7", "ust. 2 pkt 8", "ust. 2 pkt 9", "ust. 3", "ust. 3 pkt 1", "ust. 3 pkt 2", "ust. 3 pkt 3", "ust. 4", "ust. 4 pkt 1", "ust. 4 pkt 2", "ust. 4 pkt 3", "ust. 5", "ust. 6", "ust. 6 pkt 1", "ust. 6 pkt 2", "ust. 6 pkt 3", "ust. 7", "ust. 7 pkt 1", "ust. 7 pkt 1 lit. a", "ust. 7 pkt 1 lit. b", "ust. 7 pkt 1 lit. c", "ust. 7 pkt 2", "ust. 7 pkt 2 lit. a", "ust. 7 pkt 2 lit. b", "ust. 7 pkt 2 lit. c", "ust. 7 pkt 2 lit. d", "ust. 7 pkt 2 lit. e", "ust. 7 pkt 2 lit. f", "ust. 7 pkt 2 lit. g", "ust. 7 pkt 2 lit. h", "ust. 7 pkt 2 lit. i", "ust. 7 pkt 2 lit. j", "ust. 7 pkt 2 lit. k", "ust. 7 pkt 2 lit. l", "ust. 7 pkt 2 lit. m", "ust. 7 pkt 2 lit. n", "ust. 7 pkt 2 lit. o", "ust. 7 pkt 2 lit. p", "ust. 7 pkt 2 lit. q", "ust. 7 pkt 2 lit. r", "ust. 7 pkt 2 lit. s", "ust. 7 pkt 2 lit. t", "ust. 7 pkt 2 lit. u", "ust. 7 pkt 2 lit. v", "ust. 7 pkt 2 lit. w", "ust. 7 pkt 2 lit. x", "ust. 7 pkt 2 lit. y", "ust. 7 pkt 2 lit. z", "ust. 7 pkt 2 lit. za", "ust. 7 pkt 2 lit. zb", "ust. 7 pkt 2 lit. zc", "ust. 7 pkt 2 lit. zd", "ust. 7 pkt 2 lit. ze", "ust. 7 pkt 2 lit. zf", "ust. 7 pkt 2 lit. zg", "ust. 7 pkt 2 lit. zh", "ust. 7 pkt 2 lit. zi", "ust. 7 pkt 2 lit. zj", "ust. 7 pkt 2 lit. zk", "ust. 7 pkt 2 lit. zl", "ust. 7 pkt 2 lit. zm", "ust. 7 pkt 2 lit. zn", "ust. 7 pkt 2 lit. zo", "ust. 7 pkt 2 lit. zp", "ust. 7 pkt 2 lit. zq", "ust. 7 pkt 2 lit. zr", "ust. 7 pkt 2 lit. zs", "ust. 7 pkt 2 lit. zt", "ust. 7 pkt 2 lit. zu", "ust. 7 pkt 2 lit. zw", "ust. 7 pkt 2 lit. zx", "ust. 7 pkt 2 lit. zy", "ust. 7 pkt 2 lit. zz", "ust. 7 pkt 2 lit. zza", "ust. 7 pkt 2 lit. zzb", "ust. 7 pkt 2 lit. zzc", "ust. 7 pkt 2 lit. zzd", "ust. 7 pkt 2 lit. zze", "ust. 7 pkt 2 lit. zzf", "ust. 7 pkt 2 lit. zzg", "ust. 7 pkt 2 lit. zzh", "ust. 7 pkt 2 lit. zzi", "ust. 7 pkt 2 lit. zzj", "ust. 7 pkt 2 lit. zzk", "ust. 7 pkt 2 lit. zzl", "ust. 7 pkt 2 lit. zzm", "ust. 7 pkt 2 lit. zzn", "ust. 7 pkt 2 lit. zzo", "ust. 7 pkt 2 lit. zzp", "ust. 7 pkt 2 lit. zzq", "ust. 7 pkt 2 lit. zzr", "ust. 7 pkt 2 lit. zzs", "ust. 7 pkt 2 lit. zzt", "ust. 7 pkt 2 lit. zzu", "ust. 7 pkt 2 lit. zzv", "ust. 7 pkt 2 lit. zzw", "ust. 7 pkt 2 lit. zzx", "ust. 7 pkt 2 lit. zzy", "ust. 7 pkt 2 lit. zzz", "ust. 7 pkt 2 lit. zzza", "ust. 7 pkt 2 lit. zzzb", "ust. 7 pkt 2 lit. zzzc", "ust. 7 pkt 2 lit. zzzd", "ust. 7 pkt 2 lit. zzze", "ust. 7 pkt 2 lit. zzzf", "ust. 7 pkt 2 lit. zzzg", "ust. 7 pkt 2 lit. zzzh", "ust. 7 pkt 2 lit. zzzi", "ust. 7 pkt 2 lit. zzzj", "ust. 7 pkt 2 lit. zzzk", "ust. 7 pkt 2 lit. zzzl", "ust. 7 pkt 2 lit. zzzm", "ust. 7 pkt 2 lit. zzzn", "ust. 7 pkt 2 lit. zzzo", "ust. 7 pkt 2 lit. zzzp", "ust. 7 pkt 2 lit. zzzq", "ust. 8", "ust. 8 pkt 1", "ust. 8 pkt 2", "ust. 8 pkt 3", "ust. 8 pkt 4", "ust. 8 pkt 5", "ust. 8 pkt 6", "ust. 9", "ust. 9 pkt 1", "ust. 9 pkt 2", "ust. 9 pkt 3", "ust. 9 pkt 3 lit. a", "ust. 9 pkt 3 lit. b", "ust. 9 pkt 3 lit. c", "ust. 9 pkt 4", "ust. 9 pkt 5"]
  units := [⟨0, .ust⟩, ⟨1, .ust⟩, ⟨2, .pkt⟩, ⟨3, .pkt⟩, ⟨4, .pkt⟩, ⟨5, .pkt⟩, ⟨6, .pkt⟩, ⟨7, .lit⟩, ⟨8, .lit⟩, ⟨9, .lit⟩, ⟨10, .lit⟩, ⟨11, .lit⟩, ⟨12, .ust⟩, ⟨13, .ust⟩, ⟨14, .pkt⟩, ⟨15, .lit⟩, ⟨16, .lit⟩, ⟨17, .lit⟩, ⟨18, .lit⟩, ⟨19, .lit⟩, ⟨20, .lit⟩, ⟨21, .lit⟩, ⟨22, .lit⟩, ⟨23, .pkt⟩, ⟨24, .pkt⟩, ⟨25, .ust⟩, ⟨26, .ust⟩, ⟨27, .ust⟩, ⟨28, .ust⟩, ⟨29, .pkt⟩, ⟨30, .pkt⟩, ⟨31, .lit⟩, ⟨32, .lit⟩, ⟨33, .lit⟩, ⟨34, .pkt⟩, ⟨35, .pkt⟩, ⟨36, .pkt⟩, ⟨37, .pkt⟩, ⟨38, .lit⟩, ⟨39, .lit⟩, ⟨40, .pkt⟩, ⟨41, .pkt⟩, ⟨42, .pkt⟩, ⟨43, .pkt⟩, ⟨44, .pkt⟩, ⟨45, .ust⟩, ⟨46, .pkt⟩, ⟨47, .pkt⟩, ⟨48, .pkt⟩, ⟨49, .ust⟩, ⟨50, .pkt⟩, ⟨51, .pkt⟩, ⟨52, .pkt⟩, ⟨53, .ust⟩, ⟨54, .ust⟩, ⟨55, .pkt⟩, ⟨56, .pkt⟩, ⟨57, .pkt⟩, ⟨58, .ust⟩, ⟨59, .pkt⟩, ⟨60, .lit⟩, ⟨61, .lit⟩, ⟨62, .lit⟩, ⟨63, .pkt⟩, ⟨64, .lit⟩, ⟨65, .lit⟩, ⟨66, .lit⟩, ⟨67, .lit⟩, ⟨68, .lit⟩, ⟨69, .lit⟩, ⟨70, .lit⟩, ⟨71, .lit⟩, ⟨72, .lit⟩, ⟨73, .lit⟩, ⟨74, .lit⟩, ⟨75, .lit⟩, ⟨76, .lit⟩, ⟨77, .lit⟩, ⟨78, .lit⟩, ⟨79, .lit⟩, ⟨80, .lit⟩, ⟨81, .lit⟩, ⟨82, .lit⟩, ⟨83, .lit⟩, ⟨84, .lit⟩, ⟨85, .lit⟩, ⟨86, .lit⟩, ⟨87, .lit⟩, ⟨88, .lit⟩, ⟨89, .lit⟩, ⟨90, .lit⟩, ⟨91, .lit⟩, ⟨92, .lit⟩, ⟨93, .lit⟩, ⟨94, .lit⟩, ⟨95, .lit⟩, ⟨96, .lit⟩, ⟨97, .lit⟩, ⟨98, .lit⟩, ⟨99, .lit⟩, ⟨100, .lit⟩, ⟨101, .lit⟩, ⟨102, .lit⟩, ⟨103, .lit⟩, ⟨104, .lit⟩, ⟨105, .lit⟩, ⟨106, .lit⟩, ⟨107, .lit⟩, ⟨108, .lit⟩, ⟨109, .lit⟩, ⟨110, .lit⟩, ⟨111, .lit⟩, ⟨112, .lit⟩, ⟨113, .lit⟩, ⟨114, .lit⟩, ⟨115, .lit⟩, ⟨116, .lit⟩, ⟨117, .lit⟩, ⟨118, .lit⟩, ⟨119, .lit⟩, ⟨120, .lit⟩, ⟨121, .lit⟩, ⟨122, .lit⟩, ⟨123, .lit⟩, ⟨124, .lit⟩, ⟨125, .lit⟩, ⟨126, .lit⟩, ⟨127, .lit⟩, ⟨128, .lit⟩, ⟨129, .lit⟩, ⟨130, .lit⟩, ⟨131, .lit⟩, ⟨132, .lit⟩, ⟨133, .lit⟩, ⟨134, .lit⟩, ⟨135, .lit⟩, ⟨136, .lit⟩, ⟨137, .lit⟩, ⟨138, .lit⟩, ⟨139, .lit⟩, ⟨140, .lit⟩, ⟨141, .lit⟩, ⟨142, .lit⟩, ⟨143, .lit⟩, ⟨144, .lit⟩, ⟨145, .lit⟩, ⟨146, .lit⟩, ⟨147, .lit⟩, ⟨148, .lit⟩, ⟨149, .lit⟩, ⟨150, .lit⟩, ⟨151, .lit⟩, ⟨152, .lit⟩, ⟨153, .lit⟩, ⟨154, .lit⟩, ⟨155, .lit⟩, ⟨156, .lit⟩, ⟨157, .lit⟩, ⟨158, .ust⟩, ⟨159, .pkt⟩, ⟨160, .pkt⟩, ⟨161, .pkt⟩, ⟨162, .pkt⟩, ⟨163, .pkt⟩, ⟨164, .pkt⟩, ⟨165, .ust⟩, ⟨166, .pkt⟩, ⟨167, .pkt⟩, ⟨168, .pkt⟩, ⟨169, .lit⟩, ⟨170, .lit⟩, ⟨171, .lit⟩, ⟨172, .pkt⟩, ⟨173, .pkt⟩]
  refs := []
  repealed := []
  artNums := []
  gaps := []

/-- Każde odesłanie wewnętrzne w `act.refs` wskazuje jednostkę, która istnieje. -/
theorem refs_valid : act.refsValid := Act.refsValid_of_check act (by decide +kernel)

/-- Odesłania z `act.refs` nie wskazują jednostek uchylonych (te są w `deadFaults`). -/
theorem refs_live_except_faults : act.refsLive :=
  Act.refsLive_of_check act (by decide +kernel) (by decide +kernel) (by decide +kernel)

/-- Adres każdej jednostki z osobna, w kolejności tekstu. -/
def own : List Nat := []

/-- Żaden numer jednostki nie powtarza się w akcie (lista ściśle rosnąca). -/
theorem own_nodup : strictInc own = true := by decide +kernel

/-- Odesłania do jednostek, których w akcie nie ma. -/
def faults : List Ref := []

theorem faults_broken : ∀ r ∈ faults, act.broken r :=
  Act.broken_of_check act faults (by decide +kernel) (by decide +kernel) (by decide +kernel)

/-- Odesłania do jednostek, które istnieją, ale są uchylone. -/
def deadFaults : List Ref := []

theorem dead_faults : ∀ r ∈ deadFaults, act.deadRef r :=
  Act.deadRef_of_check act deadFaults (by decide +kernel) (by decide +kernel)

/-- Numery główne artykułów, rosnąco (art. 5a i 152^6 nie wchodzą, numery z uchylonych rozdziałów wchodzą). -/
theorem art_nums_sorted : sortedB act.artNums = true := by decide +kernel

/-- `act.gaps` to dokładnie luki liczone z `act.artNums` (kolejne numery różne o więcej niż 1). -/
theorem gaps_def : gapList act.artNums = act.gaps := by decide +kernel

/-- Każda luka z `act.gaps` jest prawdziwą luką: oba końce są w akcie, a numeru między nimi nie ma. -/
theorem gaps_real : ∀ g ∈ act.gaps, act.gapAt g :=
  Act.gaps_of_check act art_nums_sorted act.gaps gaps_def

/-- Akt jest poprawny: listy w postaci kanonicznej, odesłania istnieją i są żywe, adresy się nie powtarzają. -/
theorem sound_or_faults : act.sound own faults deadFaults :=
  (Act.sound_iff_ok act own faults deadFaults).2 (by decide +kernel)

end PlLaw.Acts.DU_2015_2009
