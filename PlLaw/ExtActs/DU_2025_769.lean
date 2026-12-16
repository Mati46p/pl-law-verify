import PlLaw.Ext

/-! DU/2025/769: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2025_769
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1960/168" => .obowiazujacy
  | "DU/1964/93" => .obowiazujacy
  | "DU/1968/65" => .obowiazujacy
  | "DU/1974/141" => .obowiazujacy
  | "DU/1983/207" => .obowiazujacy
  | "DU/1989/92" => .obowiazujacy
  | "DU/1990/462" => .obowiazujacy
  | "DU/1995/702" => .obowiazujacy
  | "DU/1997/152" => .obowiazujacy
  | "DU/1997/926" => .obowiazujacy
  | "DU/1997/939" => .obowiazujacy
  | "DU/1998/1118" => .obowiazujacy
  | "DU/1998/887" => .obowiazujacy
  | "DU/2001/353" => .obowiazujacy
  | "DU/2002/1112" => .obowiazujacy
  | "DU/2002/1270" => .obowiazujacy
  | "DU/2005/1398" => .obowiazujacy
  | "DU/2006/1539" => .obowiazujacy
  | "DU/2007/589" => .obowiazujacy
  | "DU/2010/857" => .obowiazujacy
  | "DU/2011/151" => .obowiazujacy
  | "DU/2011/173" => .obowiazujacy
  | "DU/2011/981" => .obowiazujacy
  | "DU/2017/59" => .obowiazujacy
  | "DU/2018/646" => .obowiazujacy
  | "DU/2018/647" => .obowiazujacy
  | "DU/2018/648" => .obowiazujacy
  | "DU/2019/1572" => .obowiazujacy
  | "DU/2019/2019" => .obowiazujacy
  | "DU/2020/1298" => .obowiazujacy
  | "DU/2022/24" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨0, "DU/1960/168"⟩, ⟨23, "DU/1964/93"⟩, ⟨27, "DU/1968/65"⟩, ⟨30, "DU/1983/207"⟩, ⟨31, "DU/1989/92"⟩, ⟨38, "DU/1990/462"⟩, ⟨39, "DU/1995/702"⟩, ⟨44, "DU/1997/152"⟩, ⟨45, "DU/1997/926"⟩, ⟨49, "DU/1997/939"⟩, ⟨50, "DU/1998/887"⟩, ⟨53, "DU/1998/1118"⟩, ⟨54, "DU/2001/353"⟩, ⟨55, "DU/2002/1112"⟩, ⟨60, "DU/2002/1270"⟩, ⟨70, "DU/2005/1398"⟩, ⟨71, "DU/2006/1539"⟩, ⟨72, "DU/2007/589"⟩, ⟨73, "DU/2010/857"⟩, ⟨74, "DU/2011/151"⟩, ⟨81, "DU/2011/173"⟩, ⟨81, "DU/1960/168"⟩, ⟨82, "DU/2011/981"⟩, ⟨83, "DU/2017/59"⟩, ⟨84, "DU/2018/646"⟩, ⟨111, "DU/2018/647"⟩, ⟨112, "DU/2018/648"⟩, ⟨115, "DU/2019/1572"⟩, ⟨118, "DU/2019/2019"⟩, ⟨141, "DU/2020/1298"⟩, ⟨142, "DU/2022/24"⟩, ⟨158, "DU/1974/141"⟩, ⟨203, "DU/1960/168"⟩, ⟨203, "DU/1983/207"⟩, ⟨203, "DU/1997/152"⟩, ⟨203, "DU/1998/1118"⟩, ⟨203, "DU/2002/1270"⟩, ⟨203, "DU/2007/589"⟩, ⟨203, "DU/2011/981"⟩, ⟨203, "DU/2018/648"⟩, ⟨203, "DU/2020/1298"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := []

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2025_769
