Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797420985;
	b=hHQ+l4FHlY58MX2oaEbdXzJe1bO8BlPFP0yeDAwnRoNvyaRUCeMRa+ELx+LQcna0W/Ux
	 tG5kzhy4cquBKftTZfTasntE+PLntBa/YhfX3y6+ZTvFm/HafJ+cKpA3bNk9iVKwMWT3U
	 UxuxiDtRlZ2KnWSP/QpzcQ1wQ7CEWcYJUM8smBQWXyYQfFH47kRB/9lLVCP78JoA79VGf
	 0BGbiOUcoCuup1fcoUG+K598TWjxHQrvH6nFdMap2VZWdNUWxwNbiFcuUG5OGk4qLb1CH
	 Vj6JzHHbaQJYM3S9+J+DAOoS2IQQ9ykftaKETqju47T5BwNobpWp/5yctvKgvMKwcyQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797420985;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=qdXBP2MrttPmQVncRItGGwPySaJlLTOKsPWZCJczYik=;
	b=cWvbsmRTUONkMRKCR2JyH43K8vZCaJyovtKqd+qmDKoHiBKvt4a/kxqqD1U33EFl+IkJ
	 thfYN0SESOT1V6SRBGU5BMyY7mgb/d+t/9faZK4CkBZM85P7in+CdH6l1wS1xwmLbCpxs
	 VDlRWzWqCsStSbnj5BlcGVDeUXkduZuGz1CLUAMe5l0O+03MLKbTE8gub/BDA6iqLmxZu
	 2Slqy0G8BhkBymZIK4ceMiAvLWbF7e+22RF1uY6hdFvmw4PAuGoXDQsJ69TbiiOl662Wg
	 IswdQ3yLnml7kiYScNZiC/G2R9wNZNYUNIrl4zQY9doF3EPN2GRanLRX1lZfe372Fcg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=NCYqH5B3;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 64C8F606A320;
	Wed, 16 Dec 2026 11:36:25 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=NCYqH5B3
Received: by smtp.kernel.org (Postfix) with ESMTPSA id EE3DA1F00936;
	Wed, 16 Dec 2026 11:36:24 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797420985;
	bh=qdXBP2MrttPmQVncRItGGwPySaJlLTOKsPWZCJczYik=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=NCYqH5B3Cl3hB2y9FPQEr2UsQx2C1bTvHzKbVWwTMGaSw7Adzik1M3sr13VkBADJN
	 AaRJQV0XXS533CIrSWwVPoF7kOwSFWtuNfEWO6Legeyo9jU2jZ1omxCHFlaMAchpzr
	 qXIGw/pcP4Mws8yQSyB4tqOoIIX23vAq73ocFcB9edNtXipUUgN1UvY0MhEW/ntgqa
	 +ImeVnkn/EKIaNPVFgtAMVMSAWUhen2Pmy2U+MWcrtQhWWMeUidiR2m2rozJk3cX53
	 n2GBUqQwu78HBcHQcwy6eBInMQ7KRmr+xVt6LBIyqX24mPDXEfxYkb3rU46hyVsP2a
	 kZh+iA16C9lIg==
Message-ID: <sashiko-outbox-272907@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2] scsi: ufs: qcom,sc7180-ufshc: dt-bindings: Document
 the Camano UFS Controller
Reply-To: sashiko-reviews@lists.linux.dev
To: "Aditya Choudhury" <mail@inferno0230.in>
Cc: linux-scsi@vger.kernel.org, devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org
In-Reply-To: <20261216-camano-ufs-v2-1-f9376ff2b02e@inferno0230.in>
References: <20261216-camano-ufs-v2-1-f9376ff2b02e@inferno0230.in>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Mailing-List: linux-scsi@vger.kernel.org
List-Id: <linux-scsi.vger.kernel.org>
List-Post: <mailto:linux-scsi@vger.kernel.org>
List-Help: <mailto:linux-scsi+help@vger.kernel.org>
List-Subscribe: <mailto:linux-scsi+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-scsi+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-scsi+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Date: Wed, 16 Dec 2026 11:36:24 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] dt-bindings: ufs: qcom,camano-ufshc requires deprecated
  jedec,ufs-2.0
--

commit e30f001a730c23522b8296b6392dc8eeb1542ac2
Author: Aditya Choudhury <mail@inferno0230.in>

scsi: ufs: qcom,sc7180-ufshc: dt-bindings: Document the Camano UFS Controll=
er

This commit adds the qcom,camano-ufshc compatible to the Qualcomm UFS
controller binding using qcom,milos-ufshc as a fallback.

> diff --git a/Documentation/devicetree/bindings/ufs/qcom,sc7180-ufshc.yaml=
 b/Documentation/devicetree/bindings/ufs/qcom,sc7180-ufshc.yaml
> index fed3e3c1a064e..04e54aa57aff8 100644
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

[Severity: Low]
Should jedec,ufs-2.0 be dropped from the qcom,camano-ufshc compatible list?

Commit 690d41fae92f ("scsi: ufs: qcom,sc7180-ufshc: dt-bindings: Add UFSHC
compatible for x1e80100") noted that Qualcomm UFSHC is no longer compatible
with the JEDEC UFS-2.0 binding and omitted jedec,ufs-2.0 from the
qcom,x1e80100-ufshc fallback entry above.  Requiring it in a new compatible
forces future Camano devicetrees to include a deprecated string.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261216-camano-ufs=
-v2-1-f9376ff2b02e@inferno0230.in?part=3D1
