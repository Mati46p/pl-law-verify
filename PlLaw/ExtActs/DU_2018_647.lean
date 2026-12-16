import PlLaw.Ext

/-! DU/2018/647: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2018_647
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1960/168" => .obowiazujacy
  | "DU/1989/92" => .obowiazujacy
  | "DU/1991/350" => .obowiazujacy
  | "DU/1994/591" => .obowiazujacy
  | "DU/1995/439" => .obowiazujacy
  | "DU/1995/702" => .obowiazujacy
  | "DU/1997/769" => .obowiazujacy
  | "DU/1997/926" => .obowiazujacy
  | "DU/1998/887" => .obowiazujacy
  | "DU/1998/930" => .obowiazujacy
  | "DU/2000/580" => .obowiazujacy
  | "DU/2002/1204" => .obowiazujacy
  | "DU/2004/535" => .obowiazujacy
  | "DU/2005/565" => .obowiazujacy
  | "DU/2012/1529" => .obowiazujacy
  | "DU/2016/1947" => .obowiazujacy
  | "DU/2016/65" => .obowiazujacy
  | "DU/2018/1629" => .obowiazujacy
  | "DU/2018/646" => .obowiazujacy
  | "DU/2018/649" => .obowiazujacy
  | "DU/2018/650" => .obowiazujacy
  | "DU/2020/2320" => .obowiazujacy
  | "DU/2021/1641" => .obowiazujacy
  | "DU/2025/1541" => .obowiazujacy
  | "DU/2025/1792" => .obowiazujacy
  | "DU/2025/769" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨15, "DU/2018/646"⟩, ⟨23, "DU/1995/439"⟩, ⟨24, "DU/2020/2320"⟩, ⟨46, "DU/2018/1629"⟩, ⟨53, "DU/2018/1629"⟩, ⟨62, "DU/1995/439"⟩, ⟨76, "DU/1998/887"⟩, ⟨77, "DU/1998/887"⟩, ⟨78, "DU/1995/702"⟩, ⟨79, "DU/1991/350"⟩, ⟨79, "DU/1998/930"⟩, ⟨79, "DU/1994/591"⟩, ⟨90, "DU/2005/565"⟩, ⟨93, "DU/2012/1529"⟩, ⟨99, "DU/2018/649"⟩, ⟨106, "DU/2018/646"⟩, ⟨151, "DU/2018/646"⟩, ⟨153, "DU/2018/646"⟩, ⟨155, "DU/2018/646"⟩, ⟨156, "DU/1960/168"⟩, ⟨164, "DU/1995/439"⟩, ⟨196, "DU/2018/1629"⟩, ⟨209, "DU/2000/580"⟩, ⟨220, "DU/2018/649"⟩, ⟨230, "DU/1960/168"⟩, ⟨288, "DU/1997/926"⟩, ⟨288, "DU/2016/1947"⟩, ⟨307, "DU/2018/1629"⟩, ⟨308, "DU/2018/1629"⟩, ⟨309, "DU/1989/92"⟩, ⟨310, "DU/1997/769"⟩, ⟨312, "DU/2018/1629"⟩, ⟨313, "DU/2018/1629"⟩, ⟨314, "DU/1989/92"⟩, ⟨335, "DU/1960/168"⟩, ⟨339, "DU/2021/1641"⟩, ⟨343, "DU/2021/1641"⟩, ⟨357, "DU/2016/65"⟩, ⟨357, "DU/2018/649"⟩, ⟨358, "DU/2016/65"⟩, ⟨360, "DU/2002/1204"⟩, ⟨360, "DU/2004/535"⟩, ⟨369, "DU/2020/2320"⟩, ⟨370, "DU/2020/2320"⟩, ⟨371, "DU/1960/168"⟩, ⟨385, "DU/2016/65"⟩, ⟨387, "DU/2016/65"⟩, ⟨414, "DU/1960/168"⟩, ⟨416, "DU/2018/650"⟩, ⟨418, "DU/2025/1792"⟩, ⟨423, "DU/2020/2320"⟩, ⟨428, "DU/2025/769"⟩, ⟨430, "DU/2025/1541"⟩, ⟨431, "DU/2018/650"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := []

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2018_647
