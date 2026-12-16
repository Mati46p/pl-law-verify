import PlLaw.Ext

/-! DU/2024/928: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2024_928
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1960/168" => .obowiazujacy
  | "DU/1974/141" => .obowiazujacy
  | "DU/1983/173" => .obowiazujacy
  | "DU/1984/24" => .obowiazujacy
  | "DU/1987/123" => .obowiazujacy
  | "DU/1990/95" => .obowiazujacy
  | "DU/1994/214" => .obowiazujacy
  | "DU/1997/553" => .obowiazujacy
  | "DU/1998/576" => .obowiazujacy
  | "DU/1998/578" => .obowiazujacy
  | "DU/2001/1148" => .obowiazujacy
  | "DU/2002/1204" => .obowiazujacy
  | "DU/2002/1270" => .obowiazujacy
  | "DU/2002/676" => .obowiazujacy
  | "DU/2005/565" => .obowiazujacy
  | "DU/2007/331" => .obowiazujacy
  | "DU/2014/932" => .obowiazujacy
  | "DU/2015/1255" => .obowiazujacy
  | "DU/2019/2019" => .obowiazujacy
  | "DU/2021/1641" => .obowiazujacy
  | "DU/2022/655" => .obowiazujacy
  | "DU/2024/928" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨17, "DU/1997/553"⟩, ⟨20, "DU/2021/1641"⟩, ⟨59, "DU/1994/214"⟩, ⟨60, "DU/2022/655"⟩, ⟨68, "DU/2019/2019"⟩, ⟨68, "DU/2014/932"⟩, ⟨69, "DU/2002/676"⟩, ⟨70, "DU/2002/676"⟩, ⟨85, "DU/1983/173"⟩, ⟨129, "DU/1974/141"⟩, ⟨168, "DU/2002/1204"⟩, ⟨187, "DU/1990/95"⟩, ⟨187, "DU/1998/578"⟩, ⟨187, "DU/1998/576"⟩, ⟨190, "DU/2007/331"⟩, ⟨218, "DU/1987/123"⟩, ⟨226, "DU/2002/1270"⟩, ⟨237, "DU/1960/168"⟩, ⟨238, "DU/1960/168"⟩, ⟨333, "DU/2005/565"⟩, ⟨350, "DU/1960/168"⟩, ⟨361, "DU/1984/24"⟩, ⟨371, "DU/2001/1148"⟩, ⟨372, "DU/1987/123"⟩, ⟨373, "DU/2024/928"⟩, ⟨375, "DU/2015/1255"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := []

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2024_928
