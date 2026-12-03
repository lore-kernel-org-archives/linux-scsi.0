Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796309669;
	b=EnXCkEhEjsDOJ/MScrJr81Www+MvnTlNtrWxHT9krajL0LgjwO9LnzVblF9CKZoDHQ0W
	 YAfvP0q+9iVfUCXGzm+bDwTV7Z77+QB1dGEpw+rwstvQLD93mfb7KGF7JEBkUVHHtwWAI
	 OqW9cAAM2+g1ORlXaLqftHcFD3HPTkcEiGvpsSgM4zNYVP/zlBB0Ahj+ujxtnqhrPZOKY
	 K5+APIVBdU6tLENxJ8CUBwEA7B0KW1TIQG6RJfqoIppPDHNcVp1L9RVrBk6Req3eYrshr
	 Ufr85GWQyLTGa6M52QWNJhjFL2xUkvkP3Do7eQ/7LkZ/9wBbFaP37uUKwrL2aH7XaUw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796309669;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=Kvkn9vIkpYTNC1t6LLS2tGq+CChNuauANKMP6XuWWQs=;
	b=hIMbU05Hc/lrRb1ZKYPNeTPnRm0CRTpufuy6OMSuqSz3RSb7W3XN58sJcHHI2JKeT+pV
	 FDI3rkix4QnfftmuomrIv3ITLlf9CrYo0OW5Kgy4T4z90Ql6jG2Eqx4L7sFrRKDRiYkgQ
	 CeVdS/7Pb3kMKlY9lH+cnDqj0TPNs3YHpS1x4E4ZTnscNa2gPHChaD2d6UO51Jd9CsACH
	 kI8EVgXL/v451oNgEQAWIT5g7aAHmHdpWBWKSadNLKu6RvVxMyzx/jYgGETIKtWnR6s7C
	 8aLFXcaWWngZ6f1mrkptPgF92D8Eki9iWiacMFJNalcHQPnELiRoVlJ6ubu0S+C/nGg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=PY6qfZRp;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with UTF8SMTPS id 4EE64606A33A;
	Thu,  3 Dec 2026 14:54:29 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=PY6qfZRp
Received: by smtp.kernel.org (Postfix) with UTF8SMTPSA id A75381F0089A;
	Thu,  3 Dec 2026 14:54:28 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796309669;
	bh=Kvkn9vIkpYTNC1t6LLS2tGq+CChNuauANKMP6XuWWQs=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=PY6qfZRp8kRS8zcgVWBAHUf8Fk++thok1MhCpevrPkQxFCX6SauDrJpFf5QnxcNz0
	 kIlXf/ODI3OjxieGlJU2K3Bol+ISzmqPQciWaRTEjtNRHdlY2CkfaLH88kCnzuMYsj
	 miafsA5NPTy1o3cu3S+SUYO8/0ULqTcqxZugA3hz+To/UegFZJIPlLphMk7PbNScr8
	 o4p+I+Z2FFvFnoW/TMAT8P95fWDyTPY4+2I+z+xD9wA5sYSpSZPn5JV4EwpUuiSc5R
	 5Kez4C/+vUBaOGyk8Jrf3G/YzVH7FzC6QmjiouLJYdRG10yu/prgJfui0H2gkUJKFP
	 mgfhQrTVtJRHQ==
Date: Thu, 3 Dec 2026 15:54:26 +0100
From: Bartosz Golaszewski <brgl@kernel.org>
To: Krzysztof Kozlowski <krzk@kernel.org>
Cc: Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>, 
	Manivannan Sadhasivam <mani@kernel.org>, Alim Akhtar <alim.akhtar@samsung.com>, 
	Bart Van Assche <bvanassche@acm.org>, Bean Huo <beanhuo@micron.com>, 
	Stanley Jhu <stanleyjhu@google.com>, Rob Herring <robh@kernel.org>, 
	Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>, 
	Bjorn Andersson <andersson@kernel.org>, linux-arm-msm@vger.kernel.org, linux-scsi@vger.kernel.org, 
	devicetree@vger.kernel.org
Subject: Re: [PATCH] scsi: ufs: qcom: dt-bindings: document the Seca UFS
 controller
Message-ID: <2z4mc4rjim2ptykr4tpg53zq362mh75dslluxoqlchtxdlidkv@3w5rxirxtjte>
References: <20261127-seca-scsi-ufs-v1-1-4af7bb40c4aa@oss.qualcomm.com>
 <179630593067.127483.11617603020481531900.b4-reply@b4>
X-Mailing-List: linux-scsi@vger.kernel.org
List-Id: <linux-scsi.vger.kernel.org>
List-Post: <mailto:linux-scsi@vger.kernel.org>
List-Help: <mailto:linux-scsi+help@vger.kernel.org>
List-Subscribe: <mailto:linux-scsi+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-scsi+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-scsi+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <179630593067.127483.11617603020481531900.b4-reply@b4>

On Thu, Dec 03, 2026 at 02:52:10PM +0100, Krzysztof Kozlowski wrote:
> On 2026-11-27 12:43 +0100, Bartosz Golaszewski wrote:
> > Document the UFS Host controller on Seca SoC. Seca uses the same
> > IP as Nord.
> > 
> > Signed-off-by: Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
> > ---
> >  Documentation/devicetree/bindings/ufs/qcom,sm8650-ufshc.yaml | 3 +++
> >  1 file changed, 3 insertions(+)
> 
> UFSHC for seca was sent, under the name of secaau. Oddly, there is no
> "seca" in internal datasheet list, only "secaau", thus all this is
> pretty confusing. However board is for "seca":
> <cover.1795517711.git.yadu.mg@oss.qualcomm.com>
> 
> Folks, I suggest to slow down till you sort out the confusion. Otherwise
> I just might mark all the patches in Patchwork as changes-requested.
>

Hi! Yes, there's been some confusion between Yadu and I on the naming of
embedded and automotive variants. Nord has never needed a separate
"nordau" name and it too is named NordAU internally, so let's follow its
example and use "seca" upstream exclusively.

Meaning: this patch is the correct one.

Bartosz
