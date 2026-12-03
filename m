Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796305936;
	b=bwqRJp8IrIDaJfFsn+LfzRulU7cXK4PvpoCOlaUo8fmhtAqyG0Bx/bHySDooLVhjy7TQ
	 T7d9FIMQ+jg0k3VHhebNNrwK2qFHV+ChufRC97jDM74A6UiQzgMcTCN3xgLzPxC05VtUL
	 KnNgNSU30BD/cne3BQvYq+e+1Vb9ehuKzytdjf9/FNnM+9M5Q+11NbeCS/3FmuhrtugcU
	 ZLeigjWSjoJBsiQ3Lxj1qXuswrDkzccZC+VIWPbeaxOgjCwNzW8HkSqV1akt5c56eIO4G
	 kA9e4qu/G1Iaav2efx7hXQMVSAAUf/KPnyQAPRS5Lt9W5j/ATZhot5l/tiEsUWC41XA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796305936;
	h=Received:DKIM-Signature:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Subject:From:To:Cc:In-Reply-To:References:
	 Date:Message-Id:X-Mailer;
	bh=UdnvE2heGoT1ZWnvJMULGsHceLCnbB1xeairTNPebn0=;
	b=tZEySM1U+WY/s17xNlelhc3YO908KzJODWTug+pbWoKbgbjT7SkVAoBDL8XlM+Me0y5+
	 iumizDfH2cGhnyf315QXR2OhbfGZbU8xGrM13ffKEHw7yzdAtoB9PDYFLQ+a0NLH/fMKX
	 /E53pqFDku1F9b/0K+H1zpl+GnQ2ldDttSu3TjnVBoIq4M59ki0C73EYmFbP41HToYT+y
	 bmdtdGijUxKwGBzJb+iqvJSj1Xk3aJ6yH7flwpDRuMC5mzb5qlu45CqGbxJRULNCwQnja
	 pzv9Ssthw7qA/tzuhp8tc7shXbqOWWPWFOyjsngXemKL2/MTnHZk33f6tgBC9T7BEjA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=UF2HCq2y;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 85848606A322;
	Thu,  3 Dec 2026 13:52:16 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=UF2HCq2y
Received: by smtp.kernel.org (Postfix) with ESMTPSA id BC9131F00898;
	Thu,  3 Dec 2026 13:52:14 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796305936;
	bh=UdnvE2heGoT1ZWnvJMULGsHceLCnbB1xeairTNPebn0=;
	h=Subject:From:To:Cc:In-Reply-To:References:Date;
	b=UF2HCq2yqGAyDawLZ5kVp0QRH48gEJwzJmzdO+nvMq64LfDYvzFywqAl/xF5sZUNw
	 GR1BHXIQ1y8mYipU6i2PB+TrsE2Z74/Fy9+otNW7y1uc0dgTVnnkkGlUumk5iQQvxs
	 pjBET3Tmgo7A8tUETP+WEDGhiIdueW464Qonb9srNXe7IVZ1luEsuO63VehfQScFEA
	 UmWwGUH2al6x+deIZNhvYcJPlD+qJFc2Pj3HUEvomM4f1pP4yrP/ltUEOmGnymYe+i
	 ahV4yC4fGeDF3bCUvra7C6mbGzibtjAMbj9WkSJLKtvWXHco/cs6mL7fJhsNv4WDEg
	 Mysq433pZbJWw==
X-Mailing-List: linux-scsi@vger.kernel.org
List-Id: <linux-scsi.vger.kernel.org>
List-Post: <mailto:linux-scsi@vger.kernel.org>
List-Help: <mailto:linux-scsi+help@vger.kernel.org>
List-Subscribe: <mailto:linux-scsi+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-scsi+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-scsi+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Subject: Re: [PATCH] scsi: ufs: qcom: dt-bindings: document the Seca UFS
 controller
From: Krzysztof Kozlowski <krzk@kernel.org>
To: Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
Cc: Manivannan Sadhasivam <mani@kernel.org>, 
 Alim Akhtar <alim.akhtar@samsung.com>, Bart Van Assche <bvanassche@acm.org>, 
 Bean Huo <beanhuo@micron.com>, Stanley Jhu <stanleyjhu@google.com>, 
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, Bjorn Andersson <andersson@kernel.org>, 
 linux-arm-msm@vger.kernel.org, linux-scsi@vger.kernel.org, 
 devicetree@vger.kernel.org, Krzysztof Kozlowski <krzk@kernel.org>
In-Reply-To: <20261127-seca-scsi-ufs-v1-1-4af7bb40c4aa@oss.qualcomm.com>
References: <20261127-seca-scsi-ufs-v1-1-4af7bb40c4aa@oss.qualcomm.com>
Date: Thu, 03 Dec 2026 14:52:10 +0100
Message-Id: <179630593067.127483.11617603020481531900.b4-reply@b4>
X-Mailer: b4 0.17-dev

On 2026-11-27 12:43 +0100, Bartosz Golaszewski wrote:
> Document the UFS Host controller on Seca SoC. Seca uses the same
> IP as Nord.
> 
> Signed-off-by: Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
> ---
>  Documentation/devicetree/bindings/ufs/qcom,sm8650-ufshc.yaml | 3 +++
>  1 file changed, 3 insertions(+)

UFSHC for seca was sent, under the name of secaau. Oddly, there is no
"seca" in internal datasheet list, only "secaau", thus all this is
pretty confusing. However board is for "seca":
<cover.1795517711.git.yadu.mg@oss.qualcomm.com>

Folks, I suggest to slow down till you sort out the confusion. Otherwise
I just might mark all the patches in Patchwork as changes-requested.

Best regards,
Krzysztof

-- 
Krzysztof Kozlowski <krzk@kernel.org>
