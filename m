Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797490154;
	b=GV+dmf+TLiaxQ6vldG75819nfAgAW2SVImANcIr4SYd0vUQqodxT0oN+qIGY1FlNuzH3
	 nWrkzXC4U3Auo9ESezrkuTxlGRC9oBv3k8tmcjiQCCENj6yFLvqvC7H8GetpKdphOprxF
	 +okHO7eEN2Nt2tOfly7EOcg4URWLSCUNgXstAiq8U00qAXdRu81zWCQig32G9RCoSiOHw
	 5dLis8eEOpfN17ZgMHvF/obd037L2iFmXapmqVTIUUbX/xYFNlfqFuT24KERYJ7Nir300
	 ro2yv9a2BEwarhjO6/sskX8mR24Wwz9avn+vDdqZWursy3lKb2LxYoPMPAwX1S+MSoA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797490154;
	h=Received:DKIM-Signature:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Subject:From:To:Cc:In-Reply-To:References:
	 Date:Message-Id:X-Mailer;
	bh=puI0byP0xKNYct6z8roENtAs110pv2AkAHbehIOXB4k=;
	b=FSHtuimOlgBY9iZgpzUeQeyenVTyFeufUE8Vv9JX+qPHUC4fak1VrDv8DJmA6m2h1N42
	 xFagW3OSMOkXxTpCer110efFSQoawcFtSF54ZYfZO5wW1DDeLGHjxhKxsWNkxDAimGPdI
	 M3/sGQQjh2VZryk4rNYIblFEJa6tSWhv7Fi55X/u7uxUdrnJh8f/wOj46OmbdUzzI8ftv
	 4ezOAkk3FwUuFT3vM0uUgIguo1gf3mY+k2aFi+0IvYyZkpWoOzm2al9ynSG+2ueS2rirf
	 /dFCrmHe3dzxgukOxG6jU8HkH3Nvop+4PS/diRbi3K8InEtqwWrfBEht/WLLBgzOM+g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Nm2UZ46d;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 21A7F606A31D;
	Thu, 17 Dec 2026 06:49:13 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Nm2UZ46d
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C59FA1F00936;
	Thu, 17 Dec 2026 06:49:12 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797490153;
	bh=puI0byP0xKNYct6z8roENtAs110pv2AkAHbehIOXB4k=;
	h=Subject:From:To:Cc:In-Reply-To:References:Date;
	b=Nm2UZ46d9eXMMB8lXKpc0Sxi2O6jmrlJANYxKC+sNxOtrs5nZLI6a5DEvskK9cuum
	 BuA63YS8CpkW7+b50Nqs9I+WffuG8x3eTu+/c4+KoZpSqH/8cKy0kziqwEC2k/giLv
	 o2/tKzb+KdZFrSV9bPMiyDvmRuaL2chVcW5uGVfcgZPiPU6amZe16AyeuTlev5TIQe
	 l6Fni92AKOELK7YGn0FV+kC9QiwrTujiI2oo+jgcfFTQxVvBfnXLx6B2ZwojSaedia
	 GfeKtZZdqIYN5uDDPihv3z8f7dCIjaazpV9sowLa6BWs9vOflsoMdUr6VqjC9667sW
	 rd9HdjFFz4J+A==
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
Subject: Re: [PATCH v2] scsi: ufs: qcom,sc7180-ufshc: dt-bindings: Document
 the Camano UFS Controller
From: Krzysztof Kozlowski <krzk@kernel.org>
To: Aditya Choudhury <mail@inferno0230.in>
Cc: Manivannan Sadhasivam <mani@kernel.org>, 
 Alim Akhtar <alim.akhtar@samsung.com>, Bart Van Assche <bvanassche@acm.org>, 
 Bean Huo <beanhuo@micron.com>, Stanley Jhu <stanleyjhu@google.com>, 
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, Bjorn Andersson <andersson@kernel.org>, 
 "James E.J. Bottomley" <James.Bottomley@HansenPartnership.com>, 
 "Martin K. Petersen" <mkp@kernel.org>, linux-arm-msm@vger.kernel.org, 
 linux-scsi@vger.kernel.org, devicetree@vger.kernel.org, 
 Krzysztof Kozlowski <krzk@kernel.org>
In-Reply-To: <20261216-camano-ufs-v2-1-f9376ff2b02e@inferno0230.in>
References: <20261216-camano-ufs-v2-1-f9376ff2b02e@inferno0230.in>
Date: Thu, 17 Dec 2026 07:49:10 +0100
Message-Id: <179749015012.16237.4248697090399780223.b4-reply@b4>
X-Mailer: b4 0.17-dev

On 2026-12-16 11:26 +0000, Aditya Choudhury wrote:
>  Documentation/devicetree/bindings/ufs/qcom,sc7180-ufshc.yaml | 6 ++++++
>  1 file changed, 6 insertions(+)
> 
> diff --git a/Documentation/devicetree/bindings/ufs/qcom,sc7180-ufshc.yaml b/Documentation/devicetree/bindings/ufs/qcom,sc7180-ufshc.yaml
> index fed3e3c1a064..04e54aa57aff 100644
> --- a/Documentation/devicetree/bindings/ufs/qcom,sc7180-ufshc.yaml
> +++ b/Documentation/devicetree/bindings/ufs/qcom,sc7180-ufshc.yaml
> @@ -40,6 +40,12 @@ properties:
>                - qcom,x1e80100-ufshc
>            - const: qcom,sm8550-ufshc
>            - const: qcom,ufshc
> +      - items:
> +          - enum:
> +              - qcom,camano-ufshc
> +          - const: qcom,milos-ufshc
> +          - const: qcom,ufshc
> +          - const: jedec,ufs-2.0

Skip the ufs-2.0 compatible, because I think it was not right for any
newer models.

Best regards,
Krzysztof

-- 
Krzysztof Kozlowski <krzk@kernel.org>
