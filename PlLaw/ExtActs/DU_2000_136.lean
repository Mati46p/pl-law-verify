import PlLaw.Ext

/-! DU/2000/136: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2000_136
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1959/62" => .obowiazujacy
  | "DU/1963/279" => .uchylony
  | "DU/1967/110" => .uchylony
  | "DU/1967/220" => .uchylony
  | "DU/1974/230" => .uchylony
  | "DU/1978/130" => .obowiazujacy
  | "DU/1980/6" => .uchylony
  | "DU/1982/19" => .obowiazujacy
  | "DU/1982/228" => .uchylony
  | "DU/1982/230" => .obowiazujacy
  | "DU/1982/52" => .uchylony
  | "DU/1982/80" => .obowiazujacy
  | "DU/1984/272" => .obowiazujacy
  | "DU/1985/49" => .obowiazujacy
  | "DU/1985/60" => .obowiazujacy
  | "DU/1989/163" => .obowiazujacy
  | "DU/1990/124" => .uchylony
  | "DU/1990/19" => .uchylony
  | "DU/1990/297" => .uchylony
  | "DU/1990/461" => .obowiazujacy
  | "DU/1990/506" => .uchylony
  | "DU/1991/155" => .uchylony
  | "DU/1991/335" => .obowiazujacy
  | "DU/1991/408" => .uchylony
  | "DU/1991/425" => .obowiazujacy
  | "DU/1991/444" => .obowiazujacy
  | "DU/1991/452" => .uchylony
  | "DU/1991/464" => .obowiazujacy
  | "DU/1991/493" => .obowiazujacy
  | "DU/1991/75" => .obowiazujacy
  | "DU/1992/254" => .obowiazujacy
  | "DU/1992/428" => .obowiazujacy
  | "DU/1994/344" => .uchylony
  | "DU/1994/388" => .obowiazujacy
  | "DU/1994/414" => .obowiazujacy
  | "DU/1994/415" => .uchylony
  | "DU/1995/1" => .uchylony
  | "DU/1995/724" => .uchylony
  | "DU/1995/78" => .obowiazujacy
  | "DU/1996/410" => .uchylony
  | "DU/1997/152" => .obowiazujacy
  | "DU/1997/153" => .uchylony
  | "DU/1997/592" => .uchylony
  | "DU/1997/602" => .obowiazujacy
  | "DU/1997/724" => .obowiazujacy
  | "DU/1997/754" => .uchylony
  | "DU/1997/774" => .uchylony
  | "DU/1997/780" => .uchylony
  | "DU/1997/883" => .uchylony
  | "DU/1997/942" => .uchylony
  | "DU/1997/943" => .obowiazujacy
  | "DU/1998/1014" => .uchylony
  | "DU/1998/576" => .obowiazujacy
  | "DU/1998/577" => .uchylony
  | "DU/1998/578" => .obowiazujacy
  | "DU/1998/668" => .obowiazujacy
  | "DU/1998/872" => .obowiazujacy
  | "DU/1999/95" => .uchylony
  | "DU/1999/96" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨0, "DU/1959/62"⟩, ⟨20, "DU/1978/130"⟩, ⟨46, "DU/1982/19"⟩, ⟨59, "DU/1982/80"⟩, ⟨63, "DU/1982/230"⟩, ⟨64, "DU/1984/272"⟩, ⟨71, "DU/1985/49"⟩, ⟨90, "DU/1985/60"⟩, ⟨134, "DU/1989/163"⟩, ⟨191, "DU/1990/461"⟩, ⟨228, "DU/1991/75"⟩, ⟨233, "DU/1991/335"⟩, ⟨256, "DU/1991/425"⟩, ⟨316, "DU/1991/444"⟩, ⟨331, "DU/1991/464"⟩, ⟨334, "DU/1991/493"⟩, ⟨339, "DU/1992/254"⟩, ⟨344, "DU/1992/428"⟩, ⟨352, "DU/1994/388"⟩, ⟨353, "DU/1994/414"⟩, ⟨382, "DU/1995/78"⟩, ⟨394, "DU/1997/152"⟩, ⟨409, "DU/1997/602"⟩, ⟨435, "DU/1997/724"⟩, ⟨450, "DU/1997/943"⟩, ⟨455, "DU/1998/576"⟩, ⟨479, "DU/1998/578"⟩, ⟨486, "DU/1998/668"⟩, ⟨487, "DU/1998/872"⟩, ⟨508, "DU/1999/96"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨1, "DU/1963/279"⟩, ⟨2, "DU/1967/110"⟩, ⟨3, "DU/1967/220"⟩, ⟨4, "DU/1974/230"⟩, ⟨26, "DU/1980/6"⟩, ⟨53, "DU/1982/52"⟩, ⟨62, "DU/1982/228"⟩, ⟨185, "DU/1990/19"⟩, ⟨186, "DU/1990/124"⟩, ⟨188, "DU/1990/297"⟩, ⟨192, "DU/1990/506"⟩, ⟨243, "DU/1991/408"⟩, ⟨325, "DU/1991/452"⟩, ⟨349, "DU/1994/344"⟩, ⟨351, "DU/1991/155"⟩, ⟨351, "DU/1997/754"⟩, ⟨362, "DU/1994/415"⟩, ⟨369, "DU/1995/1"⟩, ⟨387, "DU/1995/724"⟩, ⟨388, "DU/1996/410"⟩, ⟨404, "DU/1997/153"⟩, ⟨431, "DU/1997/592"⟩, ⟨434, "DU/1997/774"⟩, ⟨439, "DU/1997/780"⟩, ⟨444, "DU/1997/883"⟩, ⟨445, "DU/1997/942"⟩, ⟨471, "DU/1998/577"⟩, ⟨500, "DU/1998/1014"⟩, ⟨509, "DU/1999/95"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2000_136
