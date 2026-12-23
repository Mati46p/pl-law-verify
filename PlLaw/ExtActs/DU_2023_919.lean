import PlLaw.Ext

/-! DU/2023/919: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2023_919
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1974/141" => .obowiazujacy
  | "DU/1997/602" => .obowiazujacy
  | "DU/1998/1118" => .obowiazujacy
  | "DU/2000/1321" => .obowiazujacy
  | "DU/2001/1371" => .obowiazujacy
  | "DU/2005/202" => .obowiazujacy
  | "DU/2006/1635" => .obowiazujacy
  | "DU/2016/542" => .obowiazujacy
  | "DU/2018/646" => .obowiazujacy
  | "DU/2020/2056" => .obowiazujacy
  | "DU/2022/1504" => .obowiazujacy
  | "DU/2022/1510" => .uchylony
  | "DU/2022/1514" => .uchylony
  | "DU/2022/1700" => .obowiazujacy
  | "DU/2022/1854" => .uchylony
  | "DU/2022/2140" => .obowiazujacy
  | "DU/2022/2142" => .uchylony
  | "DU/2022/2201" => .uchylony
  | "DU/2022/2236" => .obowiazujacy
  | "DU/2022/2461" => .obowiazujacy
  | "DU/2022/504" => .uchylony
  | "DU/2022/988" => .uchylony
  | "DU/2023/221" => .uchylony
  | "DU/2023/240" => .obowiazujacy
  | "DU/2023/412" => .obowiazujacy
  | "DU/2023/553" => .obowiazujacy
  | "DU/2023/641" => .obowiazujacy
  | "DU/2023/760" => .obowiazujacy
  | "DU/2023/803" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨15, "DU/1997/602"⟩, ⟨28, "DU/1997/602"⟩, ⟨29, "DU/1997/602"⟩, ⟨43, "DU/1997/602"⟩, ⟨44, "DU/1997/602"⟩, ⟨67, "DU/2023/641"⟩, ⟨67, "DU/2023/803"⟩, ⟨67, "DU/2018/646"⟩, ⟨82, "DU/2016/542"⟩, ⟨244, "DU/1997/602"⟩, ⟨246, "DU/1997/602"⟩, ⟨345, "DU/2020/2056"⟩, ⟨345, "DU/2005/202"⟩, ⟨350, "DU/2005/202"⟩, ⟨518, "DU/1997/602"⟩, ⟨548, "DU/1997/602"⟩, ⟨578, "DU/2022/1504"⟩, ⟨578, "DU/2022/2461"⟩, ⟨578, "DU/1998/1118"⟩, ⟨601, "DU/2022/1700"⟩, ⟨601, "DU/2022/2140"⟩, ⟨601, "DU/2023/240"⟩, ⟨601, "DU/2023/641"⟩, ⟨601, "DU/1974/141"⟩, ⟨627, "DU/1997/602"⟩, ⟨673, "DU/2023/553"⟩, ⟨673, "DU/2023/683"⟩, ⟨673, "DU/2000/1321"⟩, ⟨674, "DU/2023/760"⟩, ⟨674, "DU/2001/1371"⟩, ⟨679, "DU/2022/2236"⟩, ⟨679, "DU/2023/412"⟩, ⟨679, "DU/2006/1635"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨15, "DU/2022/988"⟩, ⟨67, "DU/2023/221"⟩, ⟨82, "DU/2022/1854"⟩, ⟨578, "DU/2022/504"⟩, ⟨601, "DU/2022/1510"⟩, ⟨627, "DU/2022/988"⟩, ⟨673, "DU/2022/1514"⟩, ⟨674, "DU/2022/2201"⟩, ⟨679, "DU/2022/2142"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2023_919
