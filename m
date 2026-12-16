Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797416851;
	b=SXf1iwUl/+adXc9gJRLPUsHctlC7UdH73z9uYDLvBRzOdz4Nbyzn/QRh438gzd8xuX91
	 TE6/45ejF8USJxQQzgOLvRvz9ryCZLWpuaN2WWBLQYPHAGObV43qH+s12juO9izHDoSF2
	 8Xeyr2rOfReh9tODVwfSof9qvHv/n4GvoOkYG5x9KIh2nuSRG9Iyiztxk+fkJT8Pgnox6
	 UZbDHrGPd7woN7g3FLm51o/RBa4s3FXbh2yxIu8u90ceYi+9wsZeJB40VTtTOjZtPCRQO
	 msjl75EgBySc0ItRz4jUdhJix4I7h86vf1s2t4Zl2A/FEws8m/q9wigfPVuXAHbGNgg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797416851;
	h=Received:DKIM-Signature:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Subject:From:To:Cc:In-Reply-To:References:
	 Date:Message-Id:X-Mailer;
	bh=ZGPVsf7JmdLLLfxFHNABt3QZtzfFQP45foY9nv2FjY4=;
	b=fSa8SnS8dcHRoejKA66f35Wa51zHltXmLOiyagaos7ghWDMNSJp8mb0cKFaaDxo+brQr
	 Otouo1CG1zEyTO0J76smtPBKzB+8Lv6SBvLq8OnovgG1tJtbOK6xdgO7jAzQ4aA5Wa3SV
	 umbFJ0RmjVuKwnt8naPdGXe8TZFRZ7PQBfu1j5TXT6aAA66GDdcOATIBDliHNM+D7oKGO
	 lNdHYoIENBaBcel/bgr/8Qw33YZ1mtzEGoap1r0y/WmLkxWuO0C2Md8JwOcPUaoYxhGLh
	 2gYNTM+rw1dOKEtgC9mhSRUfawPSLuds831RgVyIa+TQeX5W9gXz0XVKyQEBy1hkDLQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=DD7WW1ko;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A1348606A6AA;
	Wed, 16 Dec 2026 10:27:31 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=DD7WW1ko
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B8E611F0156B;
	Wed, 16 Dec 2026 10:27:30 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797416851;
	bh=ZGPVsf7JmdLLLfxFHNABt3QZtzfFQP45foY9nv2FjY4=;
	h=Subject:From:To:Cc:In-Reply-To:References:Date;
	b=DD7WW1koA6BzzOo9tLeQD6UdH/ia6wulvZd5JcF5AaRD9VFXIcu8qam7wdDuLqNCL
	 9fuRTRbeLvzecUe7FCm1nQ/OJd/IAwcnHWHfwqlFIxFi+kW/PdEQOQnrOBHqHbGuFj
	 +f7K/MrtbVqsfxcVMTyt7hjm7VFWpur+15+iyD2iHdv2rqH9/RK2eLiEYLt/DVpast
	 EyQ1JZDun2OPv2V/LJUJ3o0MFWD3JtE1l/0DV/C9QZu1HYqU03w4p7juJfXyLclaC6
	 1dDg9/KXSnrvkuXDRWeFwTboDJYsTmXzpNw8d+nNTiYdvxYFL2fPMLgLNtpxMD2Zwj
	 DcTXy8Y/jHpHA==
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
Subject: Re: [PATCH 1/2] scsi: ufs: qcom,sc7180-ufshc: dt-bindings:
 Document the Camano UFS Controller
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
In-Reply-To: <20261214-camano-ufs-v1-1-aed11c84f7ec@inferno0230.in>
References: <20261214-camano-ufs-v1-0-aed11c84f7ec@inferno0230.in>
 <20261214-camano-ufs-v1-1-aed11c84f7ec@inferno0230.in>
Date: Wed, 16 Dec 2026 11:27:28 +0100
Message-Id: <179741684821.18224.15505421742857235212.b4-reply@b4>
X-Mailer: b4 0.17-dev

On 2026-12-14 07:38 +0000, Aditya Choudhury wrote:
> Document the UFS Controller on the Camano SoC.
> 
> Signed-off-by: Aditya Choudhury <mail@inferno0230.in>
> ---
>  Documentation/devicetree/bindings/ufs/qcom,sc7180-ufshc.yaml | 2 ++
>  1 file changed, 2 insertions(+)
> 
> diff --git a/Documentation/devicetree/bindings/ufs/qcom,sc7180-ufshc.yaml b/Documentation/devicetree/bindings/ufs/qcom,sc7180-ufshc.yaml
> index fed3e3c1a064..5a69729534af 100644
> --- a/Documentation/devicetree/bindings/ufs/qcom,sc7180-ufshc.yaml
> +++ b/Documentation/devicetree/bindings/ufs/qcom,sc7180-ufshc.yaml
> @@ -15,6 +15,7 @@ select:
>      compatible:
>        contains:
>          enum:

Reviewed-by: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>

Best regards,
Krzysztof

-- 
Krzysztof Kozlowski <krzk@kernel.org>
