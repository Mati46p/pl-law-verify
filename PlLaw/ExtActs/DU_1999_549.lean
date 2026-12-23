import PlLaw.Ext

/-! DU/1999/549: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_1999_549
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1960/168" => .obowiazujacy
  | "DU/1961/43" => .uchylony
  | "DU/1990/179" => .obowiazujacy
  | "DU/1994/535" => .obowiazujacy
  | "DU/1997/152" => .obowiazujacy
  | "DU/1997/593" => .obowiazujacy
  | "DU/1997/740" => .obowiazujacy
  | "DU/1998/1118" => .obowiazujacy
  | "DU/2001/1353" => .obowiazujacy
  | "DU/2002/1007" => .obowiazujacy
  | "DU/2002/1679" => .obowiazujacy
  | "DU/2005/1493" => .obowiazujacy
  | "DU/2010/857" => .obowiazujacy
  | "DU/2014/295" => .obowiazujacy
  | "DU/2019/1214" => .obowiazujacy
  | "DU/2021/255" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨6, "DU/2014/295"⟩, ⟨7, "DU/2021/255"⟩, ⟨9, "DU/2002/1007"⟩, ⟨141, "DU/2010/857"⟩, ⟨186, "DU/1994/535"⟩, ⟨198, "DU/1997/740"⟩, ⟨236, "DU/1997/152"⟩, ⟨243, "DU/1998/1118"⟩, ⟨300, "DU/1997/593"⟩, ⟨314, "DU/2002/1679"⟩, ⟨356, "DU/2005/1493"⟩, ⟨358, "DU/1990/179"⟩, ⟨359, "DU/2001/1353"⟩, ⟨360, "DU/2005/1493"⟩, ⟨377, "DU/2005/1493"⟩, ⟨558, "DU/2019/1214"⟩, ⟨560, "DU/2002/1007"⟩, ⟨568, "DU/1960/168"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨601, "DU/1961/43"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_1999_549
