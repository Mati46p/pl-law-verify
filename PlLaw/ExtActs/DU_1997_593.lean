import PlLaw.Ext

/-! DU/1997/593: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_1997_593
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1951/466" => .uchylony
  | "DU/1974/141" => .obowiazujacy
  | "DU/1989/158" => .uchylony
  | "DU/1991/178" => .uchylony
  | "DU/1997/152" => .obowiazujacy
  | "DU/1997/593" => .obowiazujacy
  | "DU/1997/628" => .obowiazujacy
  | "DU/2000/718" => .obowiazujacy
  | "DU/2001/763" => .obowiazujacy
  | "DU/2008/1570" => .obowiazujacy
  | "DU/2019/1026" => .obowiazujacy
  | "DU/2019/1175" => .uchylony
  | "DU/2019/1461" => .obowiazujacy
  | "DU/2020/1680" => .uchylony
  | "DU/2021/1559" => .obowiazujacy
  | "DU/2021/1997" => .obowiazujacy
  | "DU/2021/2069" => .uchylony
  | "DU/2021/2120" => .obowiazujacy
  | "DU/2021/2232" => .obowiazujacy
  | "DU/2021/790" => .uchylony
  | "DU/2022/64" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨0, "DU/2019/1461"⟩, ⟨0, "DU/2021/1997"⟩, ⟨0, "DU/2000/718"⟩, ⟨0, "DU/1997/593"⟩, ⟨1, "DU/2021/1997"⟩, ⟨51, "DU/1974/141"⟩, ⟨52, "DU/1974/141"⟩, ⟨56, "DU/2021/2120"⟩, ⟨56, "DU/2022/64"⟩, ⟨56, "DU/2008/1570"⟩, ⟨92, "DU/1974/141"⟩, ⟨97, "DU/1974/141"⟩, ⟨112, "DU/1974/141"⟩, ⟨113, "DU/1974/141"⟩, ⟨125, "DU/1974/141"⟩, ⟨153, "DU/1974/141"⟩, ⟨161, "DU/1974/141"⟩, ⟨163, "DU/1974/141"⟩, ⟨171, "DU/2021/1559"⟩, ⟨171, "DU/2021/2232"⟩, ⟨171, "DU/1997/152"⟩, ⟨172, "DU/2019/1026"⟩, ⟨172, "DU/2001/763"⟩, ⟨182, "DU/1974/141"⟩, ⟨193, "DU/1997/628"⟩, ⟨193, "DU/1974/141"⟩, ⟨198, "DU/1974/141"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨0, "DU/2019/1175"⟩, ⟨56, "DU/2021/2069"⟩, ⟨170, "DU/1991/178"⟩, ⟨171, "DU/1989/158"⟩, ⟨171, "DU/2021/790"⟩, ⟨193, "DU/2020/1680"⟩, ⟨215, "DU/1951/466"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_1997_593
