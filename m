Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.82.174
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798569976;
	b=5baxI+muq81BYkR3I+sAMwOqiAKe6lpI/SgbCGNdSFQVWxkc0PbrWRlWn5qm68oVLJIL
	 A8PslV+buw0EPEZJoblIQGnxMY4qNWvji5QvBUED5xMiM285aTVVRtdAmnpRjfHTWn/xi
	 kNil109qhtAoCa6op6LqKYfDFJ96I2/HXMX1UqqEPjKjwSrAHTx73ika9VF/e4/W1CiuA
	 45tVSNubh51xAQjVgSLeZnxdtvM0hoVdUFpEJGcGcOrFdcdfXeQRlnIppnJj8k0RYoLfr
	 W+D0b/iQkQZYSA+ukNXCgMkWUkTYgPx4syDOb9kMkrOInYzEyiGIDFbyWkV/+R46o6Q==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798569976;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=H67vAE0oamXe2N7dHG6/vHxVFcJfNwDKglFc4dnhqbQ=;
	b=qbANEdePu5zLZ/JYyMuRUKQXrmnZCqVi6MU9uSfgScm8YiPcJa9fX5h/Yb8sKjOvVboZ
	 pW7P9IW9GR3Nme4V8Wl3slWOB9B64eJhpyByq8mKU93H2ApniS3i8ennzNoXUlOc5OV8o
	 d0AJD8L373LF15W+TeVeEpCahC+DOYf8Scu4Gr5KEUpqAXC5KhXpO8njryq6W7rDYcGsB
	 sGkRSx1Ib7UzSk9cRrSi9zikM6clxG8BVMPmGv+3CQfeCCUa2WoObM/ZS4c1SKCKaRK8d
	 TwNdsllOTvtT/JzLDRuuYQSmHdJ5wdzPfWWNs3lC0spHBHz6FoILDV/+ID5b1cQla2Q==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=iz2SfHDU;
	arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.82.174
Received: from mail-dy1-f174.google.com (mail-dy1-f174.google.com [74.125.82.174])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1ADB7606A682
	for <linux-scsi@vger.kernel.org>; Tue, 29 Dec 2026 18:46:15 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1ADB7606A682
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=iz2SfHDU
Received: by mail-dy1-f174.google.com with SMTP id 5a478bee46e88-38af265f23cso14321133eec.1
        for <linux-scsi@vger.kernel.org>; Tue, 29 Dec 2026 10:46:15 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798569975; cv=none;
        d=google.com; s=arc-20260327;
        b=h4rA8E8OB5D21lnG4WeY9kADtDsHrPGFJUrGG9m1ZyGWY7fLokXfArhLhDo7DsnKGI
         Ret5bZjBAv3EG34psEscVIZPhs2not4oHiScTy01IgvVZVWBj3USeAp0M23zhYI+IIcr
         Sz/NqtxT6kV/dNRkdjhgpD6V7009k6J/J81iXz6WdjHidPAoYCJKFutDaRm3Ys5wq79d
         1snyI0+rJjpdmMhH1OCS0fAyk6bgLCYoU//fyZ1f5zfNrDBnse2d2++W1RG1eDlbLatj
         U4WzKHnVWqVqs0l1JWDJ9qPZfXxc33VMTGAsMvHpmWYj1Q39Iu0oco2JyZ/ytBvLdXq5
         kqCw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=H67vAE0oamXe2N7dHG6/vHxVFcJfNwDKglFc4dnhqbQ=;
        fh=EWLsrWGPYZrfdrdNw2aysFOR9Sy+e4N/wF1qrnVdagk=;
        b=rEfrd7V1mnfQp6WeGJLN3WGeWoHFtzVwouhLB9Uy3+cAy2qpSoqR8thfSFL34tsqPc
         /9ZidY/3mTu7HhkQE7OiDRtgpolSnzAgDkLCjZMLoHJZdo2O9+qd0rEBlVbCejwrtayL
         kA5F+9YafW4D9Tw5LoZlESaD0ius2owhbxJYeGQlzu+R6OTIFzakBjv+aY9Yhm3u524D
         5rJHah0y3DgO4fHPmZ7NROSn6r5yRGyxxOBOAqOwVRVcYHAAsAyr+k/muwjF8HqwqIRa
         2Z7/+HLKW9xYY6yqeTjcVmPHb0Bse8qMvq9jfIn1zux5Kevkg7l7qvZQFASdh2D/Bm3X
         XjcA==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798569975; x=1799174775; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=H67vAE0oamXe2N7dHG6/vHxVFcJfNwDKglFc4dnhqbQ=;
        b=iz2SfHDUd6XIZHPAqkS3FCIwja5WhcC5J4DpRmcZrUB6Hhr8wG0ox+7eL0MNL5hjTq
         /PspGJxVusui12pvMRX6u7LpCihc58UXbzXkkyQLI321TeG4hU1K0utQT44S5WrTLTBw
         eNZb0biR8gmiFIEYJaSJtmFGzhecFwyjogQVrkUa+KDTJIvAfdDDNCoC+UhITV5Ei2xy
         PUkdV9czgQGLYFkwT6N5Iub83A9bDNeXis0Y4RW/zVw/+imMva+ZVuzcx8pXFQ+cre4H
         WbOaaqefNx3MhQjeIM4UgEbCcP5pZzU84aWDkLvL28/Kqo7fx/Ho0VFTMx5oSNVrE9WL
         6ZSg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798569975; x=1799174775;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=H67vAE0oamXe2N7dHG6/vHxVFcJfNwDKglFc4dnhqbQ=;
        b=KZuOLt2OmH9QdtOadaI4EPG5nb7POHrN54p+d+tA7vgO46mlp62YZuS7IbBBIgODFz
         7htGMOKldIgQ854UNFdAaqmSKBG9X2LjKxmJE2ra8idIaIs/wOKZaLjHtTgcY7J+ZFZw
         2Epc9hty0B1DlZO6k57zbKo1VWPK+3iuuR0n+Qhdv+bTPv9obzDah4dqYZzydnGdT93C
         9ajsPePXcWSKDNpqEM+YKmrxNbR9GYXA0gFeGXs+zwl1uFyijF2zOBLkynBIPCtw1TYQ
         QeBsi7jv8IEbiSw0LJTwa6yURHXlLY0hoIdMjeSko3hmi1Sh7MM1yUsb7+DT1oAqaRog
         gi+g==
X-Forwarded-Encrypted: i=1; AL+hErFHw1E/7h4w363zMSoETmG53Cg5f7Vr1WBjiPagVtiFAIfFJ3CeuYJB7+vGFktiz4MDstjXrS6969lY@vger.kernel.org
X-Gm-Message-State: AB4q+uGyt8DIwfEKbPIdViFwWVOFNy683pQGzD8IDf83XGQTTcsngplN
	PRcfzOXCfXLc624PQT95uQgMswcrhfcJa/Kd0IOXgWsJteekkbs8CwyK2fyY6Oow1QBTnbOildr
	pavaL8apzCPF7szHNRrNUX7eZ2WUok2w=
X-Gm-Gg: AZFdTZcXRnKdzdY7F+y/jvFQAmDOc9kubcngUSooB5Ql9/Uo6d6sb2vJ6eycehb+svv
	uaL69l3a1jllCrOLXt97ALkX2Ci34EZykvQQ9Zh5BnV5P8hpJ8JJkBkZPJqWhg9DPWxdsS1IeK/
	+6GwD1Q3AbSjxLWkEi9mM2g/znRKnyMw7AV4Gp+8VkNrO3xCzFnipFrGMTrxGNRik7W1TzL/3Si
	mrupcvpS1Cn+d6t1376ogaoSI6/l9NOq9K9fZzLYMiv9fdZ311HVRnnvGoCVrxBbaNX9maPapPT
	pm4mNPcp9fVBVfcDyQEnx7BaYDNImaSatRecW7DQDdZIAQzYj7BvxfXlXtD57GKJlpI4/g5ztKH
	6/Z0tiqmro6/iFzgRzXsRoJ59fFeKziO3VmPcvbvtqWm1qJ6Lb56yp/HNO22sTf3nC71VweUIkd
	Yn/Ik=
X-Received: by 2002:a05:7300:d507:b0:386:a8a1:9855 with SMTP id
 5a478bee46e88-38b1487aeb9mr35407823eec.1.1798569975128; Tue, 29 Dec 2026
 10:46:15 -0800 (PST)
X-Mailing-List: linux-scsi@vger.kernel.org
List-Id: <linux-scsi.vger.kernel.org>
List-Post: <mailto:linux-scsi@vger.kernel.org>
List-Help: <mailto:linux-scsi+help@vger.kernel.org>
List-Subscribe: <mailto:linux-scsi+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-scsi+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-scsi+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261222040714.1229230-2-oss.patchbox@gmail.com> <edf0dff8-0f61-4109-9e3f-a30fc44a045c@linux.microsoft.com>
In-Reply-To: <edf0dff8-0f61-4109-9e3f-a30fc44a045c@linux.microsoft.com>
From: Yuho Choi <oss.patchbox@gmail.com>
Date: Tue, 29 Dec 2026 13:46:03 -0500
X-Gm-Features: Aa3M54q5l4b5gbRGKDbv3MEEV3Bi3bVOs8HLalEYtLy5dx1sph04_Gj4Y_EW_RM
Message-ID: <CAGG=RgB1+n6yE_To2Y_5ttWqAxwJPkAMgnr4dFQ3349tOxpJew@mail.gmail.com>
Subject: Re: [PATCH] scsi: storvsc: Destroy the error workqueue after closing
 the channel
To: Naman Jain <namjain@linux.microsoft.com>
Cc: "James E.J. Bottomley" <James.Bottomley@hansenpartnership.com>, 
	"Martin K. Petersen" <mkp@kernel.org>, Haiyang Zhang <haiyangz@microsoft.com>, Wei Liu <wei.liu@kernel.org>, 
	Dexuan Cui <decui@microsoft.com>, Michael Kelley <mhklinux@outlook.com>, linux-scsi@vger.kernel.org, 
	linux-hyperv@vger.kernel.org, linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

On Tue, 29 Dec 2026 at 01:30, Naman Jain <namjain@linux.microsoft.com> wrote:
>
> Similar logic exists in probe as well, please check and extend support
> in this patch.

Thank you for the review. I will check it and apply the change in v2.

Thanks,
Yuho
