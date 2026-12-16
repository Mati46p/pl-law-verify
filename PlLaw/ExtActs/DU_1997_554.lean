import PlLaw.Ext

/-! DU/1997/554: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_1997_554
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1936/283" => .obowiazujacy
  | "DU/1959/169" => .uchylony
  | "DU/1961/43" => .uchylony
  | "DU/1962/153" => .uchylony
  | "DU/1962/48" => .uchylony
  | "DU/1967/220" => .uchylony
  | "DU/1969/94" => .uchylony
  | "DU/1969/95" => .uchylony
  | "DU/1970/245" => .uchylony
  | "DU/1972/272" => .uchylony
  | "DU/1974/230" => .uchylony
  | "DU/1982/230" => .obowiazujacy
  | "DU/1983/173" => .obowiazujacy
  | "DU/1984/24" => .obowiazujacy
  | "DU/1984/98" => .uchylony
  | "DU/1985/101" => .uchylony
  | "DU/1985/17" => .uchylony
  | "DU/1985/91" => .obowiazujacy
  | "DU/1987/202" => .uchylony
  | "DU/1988/324" => .uchylony
  | "DU/1990/179" => .obowiazujacy
  | "DU/1990/180" => .uchylony
  | "DU/1990/344" => .uchylony
  | "DU/1990/462" => .obowiazujacy
  | "DU/1990/504" => .uchylony
  | "DU/1991/234" => .obowiazujacy
  | "DU/1991/236" => .obowiazujacy
  | "DU/1991/400" => .obowiazujacy
  | "DU/1991/452" => .uchylony
  | "DU/1992/498" => .uchylony
  | "DU/1993/205" => .uchylony
  | "DU/1993/211" => .obowiazujacy
  | "DU/1993/34" => .obowiazujacy
  | "DU/1993/584" => .uchylony
  | "DU/1993/598" => .uchylony
  | "DU/1994/414" => .obowiazujacy
  | "DU/1994/535" => .obowiazujacy
  | "DU/1994/591" => .obowiazujacy
  | "DU/1994/83" => .obowiazujacy
  | "DU/1994/96" => .uchylony
  | "DU/1995/18" => .uchylony
  | "DU/1995/420" => .uchylony
  | "DU/1995/439" => .obowiazujacy
  | "DU/1995/702" => .obowiazujacy
  | "DU/1995/713" => .obowiazujacy
  | "DU/1996/283" => .uchylony
  | "DU/1996/400" => .uchylony
  | "DU/1996/475" => .obowiazujacy
  | "DU/1996/55" => .obowiazujacy
  | "DU/1997/152" => .obowiazujacy
  | "DU/1997/443" => .uchylony
  | "DU/1997/592" => .uchylony
  | "DU/1997/679" => .obowiazujacy
  | "DU/1997/724" => .obowiazujacy
  | "DU/1997/754" => .uchylony
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨26, "DU/1982/230"⟩, ⟨27, "DU/1983/173"⟩, ⟨28, "DU/1984/24"⟩, ⟨31, "DU/1985/91"⟩, ⟨38, "DU/1991/236"⟩, ⟨39, "DU/1991/234"⟩, ⟨42, "DU/1993/211"⟩, ⟨45, "DU/1994/83"⟩, ⟨48, "DU/1995/439"⟩, ⟨50, "DU/1995/713"⟩, ⟨51, "DU/1995/702"⟩, ⟨53, "DU/1996/55"⟩, ⟨54, "DU/1996/475"⟩, ⟨59, "DU/1936/283"⟩, ⟨74, "DU/1982/230"⟩, ⟨75, "DU/1983/173"⟩, ⟨76, "DU/1984/24"⟩, ⟨79, "DU/1985/91"⟩, ⟨86, "DU/1991/236"⟩, ⟨87, "DU/1991/234"⟩, ⟨90, "DU/1993/34"⟩, ⟨91, "DU/1993/211"⟩, ⟨95, "DU/1994/83"⟩, ⟨97, "DU/1994/414"⟩, ⟨98, "DU/1994/535"⟩, ⟨99, "DU/1994/591"⟩, ⟨101, "DU/1995/439"⟩, ⟨103, "DU/1995/713"⟩, ⟨104, "DU/1995/702"⟩, ⟨106, "DU/1996/55"⟩, ⟨107, "DU/1996/475"⟩, ⟨108, "DU/1997/152"⟩, ⟨114, "DU/1997/679"⟩, ⟨115, "DU/1997/724"⟩, ⟨118, "DU/1990/179"⟩, ⟨120, "DU/1990/462"⟩, ⟨121, "DU/1991/400"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨2, "DU/1969/94"⟩, ⟨3, "DU/1969/95"⟩, ⟨10, "DU/1984/98"⟩, ⟨19, "DU/1961/43"⟩, ⟨20, "DU/1962/48"⟩, ⟨21, "DU/1962/153"⟩, ⟨22, "DU/1967/220"⟩, ⟨23, "DU/1970/245"⟩, ⟨24, "DU/1972/272"⟩, ⟨30, "DU/1985/17"⟩, ⟨32, "DU/1987/202"⟩, ⟨33, "DU/1988/324"⟩, ⟨35, "DU/1990/344"⟩, ⟨36, "DU/1990/504"⟩, ⟨40, "DU/1991/452"⟩, ⟨41, "DU/1992/498"⟩, ⟨43, "DU/1993/598"⟩, ⟨44, "DU/1993/584"⟩, ⟨46, "DU/1994/96"⟩, ⟨47, "DU/1995/18"⟩, ⟨49, "DU/1995/420"⟩, ⟨61, "DU/1959/169"⟩, ⟨65, "DU/1961/43"⟩, ⟨66, "DU/1962/48"⟩, ⟨67, "DU/1962/153"⟩, ⟨68, "DU/1967/220"⟩, ⟨71, "DU/1970/245"⟩, ⟨72, "DU/1972/272"⟩, ⟨73, "DU/1974/230"⟩, ⟨78, "DU/1985/17"⟩, ⟨80, "DU/1987/202"⟩, ⟨81, "DU/1988/324"⟩, ⟨83, "DU/1990/344"⟩, ⟨84, "DU/1990/504"⟩, ⟨88, "DU/1991/452"⟩, ⟨89, "DU/1992/498"⟩, ⟨92, "DU/1993/205"⟩, ⟨93, "DU/1993/598"⟩, ⟨94, "DU/1993/584"⟩, ⟨96, "DU/1994/96"⟩, ⟨100, "DU/1995/18"⟩, ⟨102, "DU/1995/420"⟩, ⟨109, "DU/1997/443"⟩, ⟨113, "DU/1997/592"⟩, ⟨116, "DU/1997/754"⟩, ⟨119, "DU/1990/180"⟩, ⟨122, "DU/1996/283"⟩, ⟨123, "DU/1985/101"⟩, ⟨128, "DU/1996/400"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_1997_554
