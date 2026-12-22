Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797972638;
	b=Eo14Bbp5zkKuPLYccUnosulRi9oPrPZ0clTSjpUEzXlofJlH6u6nTzbps7GDHPxVNWOW
	 WOr0u2O22GXffk0C92YBDsa9Mc2iwBQNG9QTZAp1uTlV4UyNRviKjYsarUqVLvFR4pUwQ
	 E8IjhGijzZoGdZsXvEz8cuv1k/0+kw6NSP9Lzcipsew9+kILaMPmki/uhz5grOlU/a6tn
	 16IYDlfDgFPuds1VB0v0UL60qsc1Rok0SC3+5vtRjRq7zcAtVB5qyLZlnrkgy5pyzshND
	 I3iSoUkUg0aYV8yczlZpOFjmZ/+nbeBT6breBWpLCZuG8sXHfq6BFsWZq9Opai3j2EQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797972638;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=N2uyl8xd0qElcOf5WUHOuLaoQwNYcWy8690RFz0vdro=;
	b=CVJKgJ5wqD8Y1S5or2b1l0dKvkVkbXb2oa6exUM7DfOgC2N+gmI5qOb6poVLlrVcGtTf
	 KVYVQyi8bhTCR+jGHkFnCBcNkTzSXrTAAVmwEzcfNSx5a/8WiE2eiAe0SOQM8FkMnToWt
	 CVAw8XuhxUFRt/P0YQKyvoVH9F8aG93n6XLLFJMFhk6x7XEhOGdaaqGvhxUoNjQDIuiAI
	 s2C3BDdwkZ3c9P0tFmsPQ0gne/BB7iEGR7r6CC08Dn+N28CJLV+2oZRY3veuVLHffQ8qG
	 Xs1BFGOURhA3lZfLCxtFIYeGSpZULVPz+gCTkUEpb2mKGf8jezToo7VsCG4kPjQnhhA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=baylibre.com;
	spf=pass smtp.mailfrom=baylibre.com;
	dkim=pass header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=npyWqR67;
	arc=none smtp.remote-ip=209.85.221.51
Received: from mail-wr1-f51.google.com (mail-wr1-f51.google.com [209.85.221.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DBB35606A339
	for <linux-scsi@vger.kernel.org>; Tue, 22 Dec 2026 20:50:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DBB35606A339
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=baylibre.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=baylibre.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=npyWqR67
Received: by mail-wr1-f51.google.com with SMTP id ffacd0b85a97d-4ecce8cff9aso833923f8f.1
        for <linux-scsi@vger.kernel.org>; Tue, 22 Dec 2026 12:50:37 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=baylibre.com; s=google; t=1797972636; x=1798577436; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=N2uyl8xd0qElcOf5WUHOuLaoQwNYcWy8690RFz0vdro=;
        b=npyWqR67qv3vF0i7djuurDb6QcSbyDrIfHMM8MqyMXGPgG3Ns9hBp76rjnY/xoNrxO
         XkRaULsNAZf8IRtD5JozGi1q1ZYgTteWKW2JRYaASIXc2NnI5liu9axZwUr5gyL+Z6qO
         DMDHenG30EKdXTjwEZukErmTNUB0oW2hUp07Hpo0TH6y1f3oF7t47e+fFjfWQ3IT2HKs
         Wyjl/z5B2gJV7Ox3aFI+ZO9Q6LHaWIjgN4s7e5uIHgnvRj9pwzjY4pXL8NPaNc/ydn8h
         wnqwiDA5I0SSmO/XTpsyRGFJZcA5fqtQuBVcwak9x5AQ7sfvhecbMlWAeHZghheVPnL2
         atRg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797972636; x=1798577436;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=N2uyl8xd0qElcOf5WUHOuLaoQwNYcWy8690RFz0vdro=;
        b=BS4QbqBq2X1rWKqKMN/8l3oLf13IrqN7Qn7MdRtSMOGbzN0TOMSp4HPWsmXsn/JFbG
         RpiGGoFt6XjDVWczB6LHUXVwM7d/oPLE1K5NqTkRQex6r9XGbeB8rlpX+1o9jrIOKOrH
         W/S9+h314HLRvTAZV6IceFCxVyBdpeFO0RuvQNvdEg9W1j8NBImzUfeu/C8ll8SunRWh
         fvET4N2SQYsOTGfgC2s0B9xlFgZBA8RDZgF/y8he1nLQnaRlsPZjtqKgJpbupN3SeUs1
         xIxWvFisLFLjS3MPfIDnhfgLFeAT2TxE0wBq7SyXe9QuTAMQDseCAwTUIzyjUTEJkmox
         /+gw==
X-Forwarded-Encrypted: i=1; AL+hErHJ04bi76RIxqCflBvYpB2MgPjwpDaSHp8OAZihyZW5yYP72cnf4AR/4qcr1b3oA2Ans9wIKNvr9Yxe@vger.kernel.org
X-Gm-Message-State: AB4q+uGvUgJNvCikNB5XJ2RHizT0/zB57T7K+VqmAavLz5YkhcRXO1tu
	raZrv9+LTAJbT59n5Mm9rnsV87SW0C8xAUR4hUC4RTX0LSHdPRA2Shh4JyrWoM2kmf0=
X-Gm-Gg: AZFdTZcwpR3A+BejMB3o+0U598BN+XRS2G6GmnSDVLUxOrA33mAOiqDequlvRoUQOcZ
	CbEiTphMkC1/D/GvGI8JyzTKDt09SmpByZiB3LGKOPAiCT2+5S3bq0mBdG+hI1mOLdpiWuiuXef
	yePFuJlgMhdogKV/hfmo0MQbuOxtvALugcrPGuMyuQzdbrJcRy7Q0mE/QBS2clfMLXsraqjs1Vp
	eEMTjaDBmwd9jU4+rgpXNLsbG6+TVwEVepHBbLOEkGQttm/Sj26Fnm3+BFMFCoNJWx+v53i9eoY
	xEj/efJshBnRxJL/vlns3L6Wep5OcITcHHrjw0BWgWZYtOosl2tid645XwjO2oaqnkCXvP3f1pE
	Rb6cpVi+PEiAPYLqwLT/bQmvL1ZQYF7Op3Z/BjCZF22pFZBK0CZNJW+fISz53LJjSlDUT0kfTHV
	+MGr4xO90E1xgDJr/9cZDGv36SpP9GA0BlUJLNTahSZMLgxqrsO21+KtRHMQIue3MwJ9U5id2IT
	6vCvbhepUDuIEe0Z2dZagEtiRrkg7+QUCDgTwt2lDH9Q1zyzG4dBr6KQInk8D8Qu3OzAkOBvehx
	SxkukOFPtH6wkX6V5m1wHAosXtDmc0ulIxgpSVjrS+5whhSWhpIyAvg=
X-Received: by 2002:a05:600c:c83:b0:4bc:38f2:701d with SMTP id 5b1f17b1804b1-4bdcf8a0cddmr61525965e9.12.1797972636152;
        Tue, 22 Dec 2026 12:50:36 -0800 (PST)
Received: from localhost ([2a02:8071:6e30:8500:1d24:d58d:2b65:c291])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ef510accc5sm26651213f8f.59.2026.12.22.12.50.34
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 12:50:35 -0800 (PST)
Date: Tue, 22 Dec 2026 21:50:33 +0100
From: Uwe =?utf-8?Q?Kleine-K=C3=B6nig?= <u.kleine-koenig@baylibre.com>
To: Larisa Grigore <larisa.grigore@oss.nxp.com>
Cc: Alim Akhtar <alim.akhtar@samsung.com>, 
	Bart Van Assche <bvanassche@acm.org>, Bean Huo <beanhuo@micron.com>, 
	Stanley Jhu <stanleyjhu@google.com>, "James E.J. Bottomley" <James.Bottomley@hansenpartnership.com>, 
	"Martin K. Petersen" <mkp@kernel.org>, Adrian Hunter <adrian.hunter@intel.com>, 
	Asutosh Das <quic_asutoshd@quicinc.com>, Can Guo <quic_cang@quicinc.com>, 
	Pedro Sousa <pedrom.sousa@synopsys.com>, Sai Krishna Potthuri <sai.krishna.potthuri@amd.com>, 
	Ajay Neeli <ajay.neeli@amd.com>, Manivannan Sadhasivam <mani@kernel.org>, 
	Peter Griffin <peter.griffin@linaro.org>, Krzysztof Kozlowski <krzk@kernel.org>, 
	Peter Wang <peter.wang@mediatek.com>, Chaotian Jing <chaotian.jing@mediatek.com>, 
	Stanley Jhu <chu.stanley@gmail.com>, Yoshihiro Shimoda <yoshihiro.shimoda.uh@renesas.com>, 
	Heiko Stuebner <heiko@sntech.de>, Orson Zhai <orsonzhai@gmail.com>, 
	Baolin Wang <baolin.wang@linux.alibaba.com>, Chunyan Zhang <zhang.lyra@gmail.com>, 
	Matthias Brugger <matthias.bgg@gmail.com>, 
	AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>, NXP S32 Linux Team <s32@nxp.com>, Rob Herring <robh@kernel.org>, 
	Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>, linux-scsi@vger.kernel.org, 
	linux-kernel@vger.kernel.org, linux-arm-msm@vger.kernel.org, linux-samsung-soc@vger.kernel.org, 
	linux-arm-kernel@lists.infradead.org, linux-mediatek@lists.infradead.org, 
	linux-renesas-soc@vger.kernel.org, linux-rockchip@lists.infradead.org, imx@lists.linux.dev, 
	devicetree@vger.kernel.org, clizzi@redhat.com, aruizrui@redhat.com, eballetb@redhat.com, 
	echanude@redhat.com
Subject: Re: [PATCH v14 14/15] ufs: s32n7: Add NXP S32N79 UFS host controller
 driver
Message-ID: <ayrhfWe9YcS5ggNy@monoceros>
References: <20261222-b4-ufs-s32n7-v14-0-3de35659645a@oss.nxp.com>
 <20261222-b4-ufs-s32n7-v14-14-3de35659645a@oss.nxp.com>
X-Mailing-List: linux-scsi@vger.kernel.org
List-Id: <linux-scsi.vger.kernel.org>
List-Post: <mailto:linux-scsi@vger.kernel.org>
List-Help: <mailto:linux-scsi+help@vger.kernel.org>
List-Subscribe: <mailto:linux-scsi+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-scsi+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-scsi+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: multipart/signed; micalg=pgp-sha512;
	protocol="application/pgp-signature"; boundary="26wtxk5j2ktwlu6c"
Content-Disposition: inline
In-Reply-To: <20261222-b4-ufs-s32n7-v14-14-3de35659645a@oss.nxp.com>


--26wtxk5j2ktwlu6c
Content-Type: text/plain; protected-headers=v1; charset=us-ascii
Content-Disposition: inline
Subject: Re: [PATCH v14 14/15] ufs: s32n7: Add NXP S32N79 UFS host controller
 driver
MIME-Version: 1.0

Hello,

On Tue, Dec 22, 2026 at 12:34:04PM +0100, Larisa Grigore wrote:
> +#include <linux/mod_devicetable.h>
> +[...]
> +#include <linux/platform_device.h>

Please don't include <linux/mod_devicetable.h>. You can just drop it as
<linux/platform_device.h> already gives you of_device_id. That way your
driver gets less unneeded dependencies and working on removing
<linux/mod_devicetable.h> I have to handle one driver less.

> [...]
> +static struct platform_driver ufs_s32n7_driver = {
> +	.probe = ufs_s32n7_probe,
> +	.remove = ufshcd_pltfrm_remove,
> +	.driver	= {
> +		.name	= "ufs-s32n7",
> +		.pm	= pm_ptr(&ufs_s32n7_pm_ops),
> +		.of_match_table	= ufs_s32n7_match,

Don't bother trying to align the = if you don't do it consistently. Just
use a single space before a = and not the tab and space mix you chose
here.

> +	},
> +};
> +
> +module_platform_driver(ufs_s32n7_driver);

Typically no empty line between the driver struct and the module_driver
macro.

Best regards
Uwe

--26wtxk5j2ktwlu6c
Content-Type: application/pgp-signature; name="signature.asc"

-----BEGIN PGP SIGNATURE-----

iQEzBAABCgAdFiEEP4GsaTp6HlmJrf7Tj4D7WH0S/k4FAmsq4pYACgkQj4D7WH0S
/k7PYAgAqLTNAG2frv8awollAms3Ll4ImdsdUrT43OpSCcn2zpDumSuiWQG1SJLO
aUKtsojU48bELaIz8NTiLr/TNN6g/SarzwEOG66eOtqwFA3tj7eCPrisXucMcILC
jVlJxGedzpGrBMxKQok/IHtacpr0735TyUC8iFsaqtZafCE+wJEoyCtNuuepRBFG
og3UTpVFZTAfth2TT/EzHwVpwUq/M+lDLZgJnsVV7XTf0kxWhlaQmpqFM8ONsTBo
lU4f1gkktu3+Q55suJwbTdQIc0xcfSpNnIuB5242peYO2SC0M4fcHlr5LbXxDxXv
JUgcN8efHATco0BAflaH83kGBABl4g==
=L+bF
-----END PGP SIGNATURE-----

--26wtxk5j2ktwlu6c--
