Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.181
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798243218;
	b=hsyDmsbO8MgHztZ9xBYdLaIPif+FLLHaiQhJEaYYUQBLA1Vr4EbmAgAqPJk8CRFV3Z/A
	 fYdeRchkl+FE5E4YadxTZt7Rq/CW4z/WuoI5sPLkFr2onPMc2fqIMb1IzuzDdFWh1nKIC
	 eMYwsi8SQ3DpTY/mVkIDG9Ef0awYqe4XATliusa8ov8jU6P5icZOdPvHnJYo7M9xtbquF
	 aHqLq1vKwdsAYx75abtpF/xSs+6jtTJ3r4jsYaQ1Ch/uAoTYw8s00j6XrfFuRGhjZU4AB
	 ks/38A89HMmnhAZtZ//FlPkIkPyKkah3BoHOPhHNGc5E2LrWAYUhTOPJVrnxFyb5PUQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798243218;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Sender:From:To:Cc:Subject:Date:Message-ID:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=o5TlYI3uLfV+EebOR5rau8D8LRWLS9aJzSm1aZ5l4cs=;
	b=cS7/u0w9HsJaMDzDNokS4XF2uQTGwG4Dt7TAFiocaiN1v4Usn3wZ1/oY73bwDe2qVago
	 KG3NvSsUn2Ablsbp0qJvPIpTig5oDEvABTDBe2ezzGnnaC0B+Bj4or77qIc4r6u+MTvYj
	 mkWa3VNrKUltYA4ZBQI/mp+cURibNuBu3rO7zNMzkGV2QnG9hjpwdNtu9hntEStv1PvRl
	 bl/GTwdyjaSEcKmMqf/4xRQQexkESxnIXSwjWQz33/vlOeqI6wfN/UA87nMkOA6cQRpkK
	 yt3Vwn+CuqmoQd2iZMxGuU0R8ofrb00olp4yTHLtpEY8oW1lT4arHfF3iaobUbHN6Wg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=YnDhwgkC;
	arc=none smtp.remote-ip=74.125.82.181
Received: from mail-dy1-f181.google.com (mail-dy1-f181.google.com [74.125.82.181])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7332C606A31A
	for <linux-scsi@vger.kernel.org>; Sat, 26 Dec 2026 00:00:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7332C606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=YnDhwgkC
Received: by mail-dy1-f181.google.com with SMTP id 5a478bee46e88-38ab8092b33so5957264eec.1
        for <linux-scsi@vger.kernel.org>; Fri, 25 Dec 2026 16:00:18 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798243217; x=1798848017; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:sender:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=o5TlYI3uLfV+EebOR5rau8D8LRWLS9aJzSm1aZ5l4cs=;
        b=YnDhwgkCR42c8MMpRiHi0muZbsm4EFmrurA6bomqN55aARM0iHK+rsZmmEgYodPHwQ
         BuuliofPsEQXgkKUGsyxFfjHX6x5jvoxS3Op5TtudQCTd054T0/cGV2AFuUi3H49jIs0
         BjFhoB1rY/NKaaosIO/QMC5VTVFR2tZDsCOMfgZA2UnUuNtZCODd24mU9YQiGsezKVG1
         zEq8yrAYoevE0N2U4FuSCFr9oe78mQ72kArnRGm0L3gcBScCSXZf76C9T3JbigGGoC4J
         vwLVtF3o4gO4jeQFM+TtFCG/NuSu8mwd0/6VTK33hJ0NQeSoYmA5yhprxgSa7U492DM8
         9MFQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798243217; x=1798848017;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:sender:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=o5TlYI3uLfV+EebOR5rau8D8LRWLS9aJzSm1aZ5l4cs=;
        b=RgwAG8KeHWxFz/yFuYS8Hn0Ca39ql+IuAPkP1h5scnH6i3mzw+jDIeVB0ZIHBa1rBO
         Sko9y/ahazFtNFUME59ysskx8rUbbg6vSQ2PF+WXExlwvIaji3w3C0JOORUw3s8SKqns
         9W51MJ9VORvQN5LQwAhKhY3iICi4iUi7B06XsKAQtTRs98PnAqkgq8qhbs8LUwxhJfz/
         6wRxJd3dcpvtiV6zyEv6AOFq3Qbi73E+le00V5Co8BOg4weKyTZYsDIhREgVqFRGdPHN
         eYwpihMA7DrjfsBub96GajZT0uAHgOblGQyiYXJZ8GVqMGnLSZKkXnpGZ30JamuhCeAX
         sl8w==
X-Forwarded-Encrypted: i=1; AL+hErGQ9sZtFLKBmXAnpjcq11rKxBSkFNXAsu7RJwXj5UeTJcv5GeNhE0S3f452L2GLXd7ugi3TtQerSVtD@vger.kernel.org
X-Gm-Message-State: AB4q+uGbqaFNmqBamPZEPQvnMDBzzmQaIdoQ7xtyOpbKbouf+bWY21eF
	SARzDpA4PMshF06/Zzo3Y0W/oRFyqxYGrIiK8RQvN86+DE6zjUPIxHXL
X-Gm-Gg: AZFdTZezR54ws9KQChXCuR+2+rVhrU7+YN4+Xmbc61DDcuV+3oPCN3Ny0fZGmkaDZi3
	C0Ezh2nbiKSV/gPzJ5fN5CtIErLo09BY2aW6uF6OL0+zctc8nu8NbpD+0bMyq77YGwJJQ8To/T1
	wynu15AOCSZnV87sJ4Vc7fdBFazqe9LEdoxEcLwmZQgEBrc4vj/JbShHT/CdZX6qqKQliWkBvNj
	0rmBiOfuYEXK1Vg//hlj15uQbQ2R/REOTp2gMjbtWIVSdFGPjEZAywQ31R7CW2kbK0BkdvpBu/+
	ckbkxdHsaIKPhZRiAPGUmQRExCjBO7+M7uBfGEaPNtb2botAjyWyhCIa39Lf6XXtqqg/eXUJA9u
	EerVxme2l+XyQnI+y3RpukKoDfPoEmtcXXy0xanhsYaEPchjYe3low7mTQk+agpBXnD9rVRKyeR
	8NHxYdvI6EPMxgU9J9mHhxY9vF+sWe3O4c5ww3BMcxUDr/xe/Y/F2Q02BiW2AKYUEhnRNcgRvQ8
	WdQzAf+dKYYmce4QoMAbQIIUCf6d7mg7VcaA8qflojnD3f2n3iEOuINMhnJZi96d0RqDSuGgFet
	U4a6pQkY1cqNwwQp0qTx4txhxsW39LHEUzkWYINwaJ8Uha2qYEacN+uBqHuvzdiKcil1dd8Jbds
	T6XUEjmIF4lSarwBSxGmGzPPdx8XKVg+zy9QLYiI=
X-Received: by 2002:a05:7300:80d5:b0:376:19bd:2af9 with SMTP id 5a478bee46e88-38b2787ba68mr18977490eec.5.1798243217507;
        Fri, 25 Dec 2026 16:00:17 -0800 (PST)
Received: from nb-x1-03 ([181.120.128.18])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38d2c04302asm12460040eec.13.2026.12.25.16.00.15
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 25 Dec 2026 16:00:17 -0800 (PST)
Sender: Ciro Iriarte <ciro.iriarte@gmail.com>
From: Ciro Iriarte <ciro.iriarte+software@gmail.com>
To: Sujal Tuladhar <sujaltuladhar1231@gmail.com>
Cc: "Martin K. Petersen" <mkp@kernel.org>, target-devel@vger.kernel.org, linux-scsi@vger.kernel.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH v2 2/4] scsi: target: core: Reject WRITE SAME and UNMAP without a data-out buffer
Date: Fri, 25 Dec 2026 21:00:03 -0300
Message-ID: <e2742d3b-b74a-4791-87e9-50bd43773fdd@gmail.com>
In-Reply-To: <20261225075804.87746-1-sujaltuladhar1231@gmail.com>
References: <3b6ef252-c1c7-4f71-8c40-0acdf84a8c7b@gmail.com> <5813530f-317e-4164-b85d-9e03d36290b3@gmail.com> <5737067b-9103-4592-b3a9-06b4cd0589e7@gmail.com> <20261225075804.87746-1-sujaltuladhar1231@gmail.com>
X-Mailing-List: linux-scsi@vger.kernel.org
List-Id: <linux-scsi.vger.kernel.org>
List-Post: <mailto:linux-scsi@vger.kernel.org>
List-Help: <mailto:linux-scsi+help@vger.kernel.org>
List-Subscribe: <mailto:linux-scsi+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-scsi+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-scsi+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi Sujal,

Agreed, I missed your WRITE SAME patch, and this reply when I sent
v3 [1]. v3 2/4 still has the WRITE SAME check and does not apply on top
of yours.

Martin, please take Sujal's WRITE SAME patch. I will send v4 with 2/4
reduced to the UNMAP check, based on it. Patch 1 relies on a WRITE SAME
without a data-out buffer being rejected; with Sujal's patch that is
still the case.

[1] https://lore.kernel.org/all/fef5fe27-c0d0-4588-afc4-fea4e30a6811@gmail.com/
