import PlLaw.Ext

/-! DU/1991/24: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_1991_24
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1964/296" => .obowiazujacy
  | "DU/1964/93" => .obowiazujacy
  | "DU/1974/141" => .obowiazujacy
  | "DU/1982/268" => .uchylony
  | "DU/1991/75" => .obowiazujacy
  | "DU/1997/926" => .obowiazujacy
  | "DU/1998/1118" => .obowiazujacy
  | "DU/1998/887" => .obowiazujacy
  | "DU/1999/636" => .obowiazujacy
  | "DU/2001/1198" => .obowiazujacy
  | "DU/2003/2255" => .obowiazujacy
  | "DU/2003/873" => .obowiazujacy
  | "DU/2004/1252" => .obowiazujacy
  | "DU/2006/1043" => .obowiazujacy
  | "DU/2009/1240" => .obowiazujacy
  | "DU/2015/1844" => .obowiazujacy
  | "DU/2017/59" => .obowiazujacy
  | "DU/2018/646" => .obowiazujacy
  | "DU/2019/303" => .obowiazujacy
  | "DU/2024/1674" => .obowiazujacy
  | "DU/2025/620" => .obowiazujacy
  | "DU/2025/621" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨4, "DU/2006/1043"⟩, ⟨5, "DU/2006/1043"⟩, ⟨6, "DU/2006/1043"⟩, ⟨8, "DU/2025/621"⟩, ⟨57, "DU/2018/646"⟩, ⟨62, "DU/1998/887"⟩, ⟨66, "DU/1998/887"⟩, ⟨67, "DU/1998/887"⟩, ⟨69, "DU/2025/620"⟩, ⟨69, "DU/1998/887"⟩, ⟨70, "DU/1998/887"⟩, ⟨71, "DU/1998/887"⟩, ⟨83, "DU/1998/1118"⟩, ⟨90, "DU/2004/1252"⟩, ⟨90, "DU/2019/303"⟩, ⟨142, "DU/1974/141"⟩, ⟨167, "DU/1999/636"⟩, ⟨191, "DU/2019/303"⟩, ⟨201, "DU/2018/646"⟩, ⟨206, "DU/1998/887"⟩, ⟨388, "DU/1991/75"⟩, ⟨416, "DU/2024/1674"⟩, ⟨473, "DU/1974/141"⟩, ⟨477, "DU/2003/2255"⟩, ⟨498, "DU/2019/303"⟩, ⟨502, "DU/1964/296"⟩, ⟨513, "DU/2025/620"⟩, ⟨514, "DU/1998/887"⟩, ⟨515, "DU/2017/59"⟩, ⟨517, "DU/1998/887"⟩, ⟨518, "DU/1998/887"⟩, ⟨546, "DU/1997/926"⟩, ⟨627, "DU/1974/141"⟩, ⟨654, "DU/1997/926"⟩, ⟨673, "DU/1964/93"⟩, ⟨701, "DU/2001/1198"⟩, ⟨706, "DU/1964/93"⟩, ⟨718, "DU/1964/93"⟩, ⟨726, "DU/1974/141"⟩, ⟨742, "DU/2018/646"⟩, ⟨854, "DU/2003/873"⟩, ⟨863, "DU/2003/873"⟩, ⟨864, "DU/2009/1240"⟩, ⟨864, "DU/2003/873"⟩, ⟨866, "DU/2015/1844"⟩, ⟨867, "DU/2009/1240"⟩, ⟨921, "DU/1964/93"⟩, ⟨928, "DU/1964/93"⟩, ⟨936, "DU/1974/141"⟩, ⟨945, "DU/1964/93"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨1009, "DU/1982/268"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_1991_24
