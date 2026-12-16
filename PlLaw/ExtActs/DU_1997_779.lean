import PlLaw.Ext

/-! DU/1997/779: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_1997_779
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1974/141" => .obowiazujacy
  | "DU/1982/230" => .obowiazujacy
  | "DU/1991/234" => .obowiazujacy
  | "DU/1994/195" => .uchylony
  | "DU/1994/396" => .obowiazujacy
  | "DU/1995/601" => .obowiazujacy
  | "DU/1997/555" => .obowiazujacy
  | "DU/1997/602" => .obowiazujacy
  | "DU/1997/779" => .obowiazujacy
  | "DU/1999/549" => .obowiazujacy
  | "DU/2000/718" => .obowiazujacy
  | "DU/2011/13" => .obowiazujacy
  | "DU/2013/628" => .obowiazujacy
  | "DU/2019/125" => .obowiazujacy
  | "DU/2019/1461" => .obowiazujacy
  | "DU/2019/1795" => .uchylony
  | "DU/2019/2418" => .uchylony
  | "DU/2019/263" => .uchylony
  | "DU/2020/1320" => .uchylony
  | "DU/2020/2112" => .obowiazujacy
  | "DU/2021/1023" => .obowiazujacy
  | "DU/2021/1119" => .uchylony
  | "DU/2021/1162" => .obowiazujacy
  | "DU/2021/1371" => .uchylony
  | "DU/2021/1641" => .obowiazujacy
  | "DU/2021/450" => .uchylony
  | "DU/2021/534" => .uchylony
  | "DU/2021/694" => .obowiazujacy
  | "DU/2021/720" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨0, "DU/2019/1461"⟩, ⟨0, "DU/2020/2112"⟩, ⟨0, "DU/2000/718"⟩, ⟨0, "DU/1997/779"⟩, ⟨1, "DU/2020/2112"⟩, ⟨84, "DU/2019/125"⟩, ⟨85, "DU/2021/463"⟩, ⟨85, "DU/2021/694"⟩, ⟨85, "DU/2021/720"⟩, ⟨85, "DU/2021/1641"⟩, ⟨85, "DU/1997/602"⟩, ⟨90, "DU/2011/13"⟩, ⟨144, "DU/2021/1023"⟩, ⟨144, "DU/1997/555"⟩, ⟨148, "DU/1982/230"⟩, ⟨159, "DU/2013/628"⟩, ⟨160, "DU/2013/628"⟩, ⟨161, "DU/2013/628"⟩, ⟨162, "DU/2013/628"⟩, ⟨172, "DU/1999/549"⟩, ⟨174, "DU/2013/628"⟩, ⟨177, "DU/2013/628"⟩, ⟨178, "DU/2013/628"⟩, ⟨203, "DU/2021/1162"⟩, ⟨203, "DU/1974/141"⟩, ⟨247, "DU/1991/234"⟩, ⟨258, "DU/1994/396"⟩, ⟨258, "DU/1995/601"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨0, "DU/2019/1795"⟩, ⟨85, "DU/2021/450"⟩, ⟨90, "DU/2021/1371"⟩, ⟨144, "DU/2021/534"⟩, ⟨148, "DU/2021/1119"⟩, ⟨159, "DU/2019/2418"⟩, ⟨203, "DU/2020/1320"⟩, ⟨247, "DU/2019/263"⟩, ⟨258, "DU/1994/195"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_1997_779
