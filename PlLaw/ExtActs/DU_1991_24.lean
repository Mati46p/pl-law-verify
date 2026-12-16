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
  | "DU/1990/90" => .uchylony
  | "DU/1991/24" => .obowiazujacy
  | "DU/1991/450" => .uchylony
  | "DU/1991/75" => .obowiazujacy
  | "DU/1996/461" => .obowiazujacy
  | "DU/1997/926" => .obowiazujacy
  | "DU/1997/943" => .obowiazujacy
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
  | "DU/2025/1160" => .obowiazujacy
  | "DU/2025/620" => .obowiazujacy
  | "DU/2025/621" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨5, "DU/2006/1043"⟩, ⟨6, "DU/2006/1043"⟩, ⟨8, "DU/2025/621"⟩, ⟨57, "DU/2018/646"⟩, ⟨62, "DU/1998/887"⟩, ⟨65, "DU/1998/887"⟩, ⟨66, "DU/1998/887"⟩, ⟨67, "DU/2025/620"⟩, ⟨67, "DU/1998/887"⟩, ⟨68, "DU/1998/887"⟩, ⟨69, "DU/1998/887"⟩, ⟨82, "DU/1998/1118"⟩, ⟨88, "DU/2004/1252"⟩, ⟨88, "DU/2019/303"⟩, ⟨141, "DU/1974/141"⟩, ⟨166, "DU/1999/636"⟩, ⟨190, "DU/2019/303"⟩, ⟨201, "DU/2018/646"⟩, ⟨206, "DU/1998/887"⟩, ⟨392, "DU/1991/75"⟩, ⟨420, "DU/2024/1674"⟩, ⟨477, "DU/1974/141"⟩, ⟨481, "DU/2003/2255"⟩, ⟨502, "DU/2019/303"⟩, ⟨506, "DU/1964/296"⟩, ⟨516, "DU/2025/620"⟩, ⟨517, "DU/1998/887"⟩, ⟨517, "DU/2017/59"⟩, ⟨519, "DU/1998/887"⟩, ⟨520, "DU/1998/887"⟩, ⟨548, "DU/1997/926"⟩, ⟨632, "DU/1974/141"⟩, ⟨659, "DU/1997/926"⟩, ⟨678, "DU/1964/93"⟩, ⟨706, "DU/2001/1198"⟩, ⟨711, "DU/1964/93"⟩, ⟨723, "DU/1964/93"⟩, ⟨731, "DU/1974/141"⟩, ⟨747, "DU/2018/646"⟩, ⟨861, "DU/2003/873"⟩, ⟨871, "DU/2003/873"⟩, ⟨872, "DU/2009/1240"⟩, ⟨872, "DU/2003/873"⟩, ⟨874, "DU/2015/1844"⟩, ⟨875, "DU/2009/1240"⟩, ⟨929, "DU/1964/93"⟩, ⟨936, "DU/1964/93"⟩, ⟨944, "DU/1974/141"⟩, ⟨953, "DU/1964/93"⟩, ⟨1001, "DU/1991/24"⟩, ⟨1003, "DU/2025/621"⟩, ⟨1007, "DU/2025/620"⟩, ⟨1012, "DU/1996/461"⟩, ⟨1013, "DU/1997/943"⟩, ⟨1015, "DU/2025/1160"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨1000, "DU/1982/268"⟩, ⟨1010, "DU/1990/90"⟩, ⟨1018, "DU/1991/450"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_1991_24
