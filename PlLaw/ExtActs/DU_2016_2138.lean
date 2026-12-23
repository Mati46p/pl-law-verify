import PlLaw.Ext

/-! DU/2016/2138: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2016_2138
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1960/168" => .obowiazujacy
  | "DU/1964/296" => .obowiazujacy
  | "DU/1967/220" => .uchylony
  | "DU/1974/117" => .obowiazujacy
  | "DU/1974/141" => .obowiazujacy
  | "DU/1974/282" => .uchylony
  | "DU/1991/351" => .obowiazujacy
  | "DU/1991/444" => .obowiazujacy
  | "DU/1994/36" => .obowiazujacy
  | "DU/1995/433" => .obowiazujacy
  | "DU/1996/56" => .obowiazujacy
  | "DU/1997/553" => .obowiazujacy
  | "DU/1997/555" => .obowiazujacy
  | "DU/1997/557" => .obowiazujacy
  | "DU/1998/887" => .obowiazujacy
  | "DU/1999/1063" => .obowiazujacy
  | "DU/1999/930" => .obowiazujacy
  | "DU/2001/967" => .uchylony
  | "DU/2003/1750" => .uchylony
  | "DU/2003/760" => .uchylony
  | "DU/2003/789" => .obowiazujacy
  | "DU/2004/1001" => .uchylony
  | "DU/2004/2135" => .obowiazujacy
  | "DU/2006/709" => .obowiazujacy
  | "DU/2009/1474" => .uchylony
  | "DU/2013/189" => .uchylony
  | "DU/2013/852" => .obowiazujacy
  | "DU/2014/1822" => .obowiazujacy
  | "DU/2014/213" => .uchylony
  | "DU/2014/932" => .obowiazujacy
  | "DU/2015/2100" => .uchylony
  | "DU/2016/1020" => .obowiazujacy
  | "DU/2016/1037" => .uchylony
  | "DU/2016/1108" => .uchylony
  | "DU/2016/1137" => .uchylony
  | "DU/2016/1318" => .uchylony
  | "DU/2016/1534" => .uchylony
  | "DU/2016/1579" => .obowiazujacy
  | "DU/2016/1666" => .uchylony
  | "DU/2016/1726" => .uchylony
  | "DU/2016/1727" => .uchylony
  | "DU/2016/1749" => .uchylony
  | "DU/2016/1793" => .uchylony
  | "DU/2016/1807" => .obowiazujacy
  | "DU/2016/1822" => .uchylony
  | "DU/2016/1823" => .obowiazujacy
  | "DU/2016/1860" => .obowiazujacy
  | "DU/2016/191" => .uchylony
  | "DU/2016/1920" => .obowiazujacy
  | "DU/2016/1923" => .obowiazujacy
  | "DU/2016/1948" => .obowiazujacy
  | "DU/2016/1955" => .obowiazujacy
  | "DU/2016/2003" => .obowiazujacy
  | "DU/2016/207" => .uchylony
  | "DU/2016/2137" => .uchylony
  | "DU/2016/23" => .uchylony
  | "DU/2016/422" => .obowiazujacy
  | "DU/2016/616" => .uchylony
  | "DU/2016/645" => .uchylony
  | "DU/2016/772" => .uchylony
  | "DU/2016/868" => .obowiazujacy
  | "DU/2016/871" => .uchylony
  | "DU/2016/903" => .obowiazujacy
  | "DU/2016/904" => .obowiazujacy
  | "DU/2016/963" => .uchylony
  | "DU/2016/996" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨73, "DU/2016/868"⟩, ⟨73, "DU/2016/996"⟩, ⟨73, "DU/2016/1579"⟩, ⟨73, "DU/1960/168"⟩, ⟨74, "DU/2016/1823"⟩, ⟨74, "DU/2016/1860"⟩, ⟨74, "DU/2016/1948"⟩, ⟨74, "DU/1964/296"⟩, ⟨81, "DU/1974/117"⟩, ⟨82, "DU/1974/141"⟩, ⟨109, "DU/2016/298"⟩, ⟨109, "DU/2016/904"⟩, ⟨109, "DU/1991/351"⟩, ⟨110, "DU/2016/422"⟩, ⟨110, "DU/2016/586"⟩, ⟨110, "DU/2016/903"⟩, ⟨110, "DU/2016/1020"⟩, ⟨110, "DU/2016/1948"⟩, ⟨110, "DU/1991/444"⟩, ⟨111, "DU/1994/36"⟩, ⟨115, "DU/2016/1948"⟩, ⟨115, "DU/2016/2003"⟩, ⟨115, "DU/1995/433"⟩, ⟨116, "DU/2013/852"⟩, ⟨116, "DU/2014/932"⟩, ⟨116, "DU/1996/56"⟩, ⟨120, "DU/1997/553"⟩, ⟨123, "DU/2016/1948"⟩, ⟨123, "DU/1997/555"⟩, ⟨131, "DU/1997/557"⟩, ⟨136, "DU/1998/887"⟩, ⟨137, "DU/1999/930"⟩, ⟨140, "DU/1999/1063"⟩, ⟨144, "DU/2016/1823"⟩, ⟨144, "DU/2016/1920"⟩, ⟨144, "DU/2016/1923"⟩, ⟨144, "DU/2016/1948"⟩, ⟨144, "DU/2003/789"⟩, ⟨147, "DU/2014/1822"⟩, ⟨165, "DU/2016/1807"⟩, ⟨165, "DU/2016/1860"⟩, ⟨165, "DU/2016/1948"⟩, ⟨165, "DU/2004/2135"⟩, ⟨166, "DU/2016/1955"⟩, ⟨166, "DU/2006/709"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨0, "DU/2016/1534"⟩, ⟨0, "DU/1967/220"⟩, ⟨73, "DU/2016/23"⟩, ⟨74, "DU/2016/1822"⟩, ⟨81, "DU/2016/871"⟩, ⟨82, "DU/2016/1666"⟩, ⟨86, "DU/2016/616"⟩, ⟨86, "DU/1974/282"⟩, ⟨109, "DU/2016/191"⟩, ⟨110, "DU/2015/2100"⟩, ⟨111, "DU/2016/1037"⟩, ⟨115, "DU/2016/207"⟩, ⟨116, "DU/2013/189"⟩, ⟨120, "DU/2016/1137"⟩, ⟨123, "DU/2016/1749"⟩, ⟨136, "DU/2016/963"⟩, ⟨137, "DU/2016/2137"⟩, ⟨140, "DU/2016/1108"⟩, ⟨143, "DU/2001/967"⟩, ⟨143, "DU/2003/1750"⟩, ⟨144, "DU/2016/1727"⟩, ⟨147, "DU/2014/213"⟩, ⟨147, "DU/2003/760"⟩, ⟨150, "DU/2016/1726"⟩, ⟨150, "DU/2003/1750"⟩, ⟨162, "DU/2016/645"⟩, ⟨162, "DU/2004/1001"⟩, ⟨165, "DU/2016/1793"⟩, ⟨166, "DU/2016/1318"⟩, ⟨169, "DU/2016/772"⟩, ⟨169, "DU/2009/1474"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2016_2138
