import PlLaw.Ext

/-! DU/2004/1207: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2004_1207
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1960/168" => .obowiazujacy
  | "DU/1964/93" => .obowiazujacy
  | "DU/1966/151" => .obowiazujacy
  | "DU/1974/141" => .obowiazujacy
  | "DU/1991/234" => .obowiazujacy
  | "DU/1997/932" => .uchylony
  | "DU/1997/934" => .obowiazujacy
  | "DU/1998/1118" => .obowiazujacy
  | "DU/1998/887" => .obowiazujacy
  | "DU/2003/535" => .obowiazujacy
  | "DU/2004/1205" => .obowiazujacy
  | "DU/2004/1546" => .obowiazujacy
  | "DU/2006/1119" => .obowiazujacy
  | "DU/2006/1121" => .obowiazujacy
  | "DU/2011/1385" => .obowiazujacy
  | "DU/2013/1289" => .obowiazujacy
  | "DU/2013/1291" => .obowiazujacy
  | "DU/2015/1844" => .obowiazujacy
  | "DU/2018/2215" => .obowiazujacy
  | "DU/2020/2320" => .obowiazujacy
  | "DU/2025/1216" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨5, "DU/1974/141"⟩, ⟨6, "DU/1964/93"⟩, ⟨8, "DU/2015/1844"⟩, ⟨9, "DU/2004/1546"⟩, ⟨11, "DU/1997/934"⟩, ⟨13, "DU/2004/1205"⟩, ⟨18, "DU/1964/93"⟩, ⟨20, "DU/2006/1119"⟩, ⟨21, "DU/1998/887"⟩, ⟨23, "DU/2004/1205"⟩, ⟨31, "DU/2018/2215"⟩, ⟨123, "DU/1991/234"⟩, ⟨150, "DU/2018/2215"⟩, ⟨151, "DU/2018/2215"⟩, ⟨176, "DU/1966/151"⟩, ⟨176, "DU/2013/1289"⟩, ⟨256, "DU/1998/1118"⟩, ⟨280, "DU/2004/1546"⟩, ⟨284, "DU/1998/887"⟩, ⟨384, "DU/1960/168"⟩, ⟨416, "DU/2013/1291"⟩, ⟨417, "DU/2006/1121"⟩, ⟨418, "DU/2011/1385"⟩, ⟨443, "DU/2003/535"⟩, ⟨473, "DU/2020/2320"⟩, ⟨497, "DU/2004/1205"⟩, ⟨498, "DU/2018/2215"⟩, ⟨511, "DU/1964/93"⟩, ⟨517, "DU/1998/887"⟩, ⟨521, "DU/1997/934"⟩, ⟨532, "DU/1964/93"⟩, ⟨557, "DU/2025/1216"⟩, ⟨563, "DU/1997/934"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨554, "DU/1997/932"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2004_1207
