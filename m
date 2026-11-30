Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.46
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796012316;
	b=Uq/HxZ8ho+V9HT9lSjnuazM1rfOBj2ELL09F+iz1O4x4scleimR6Ms4c71+6d36ICeeI
	 U+/9c9Q8fd8KBrsAlgk6tH3wLiij879EBpRYb/qwELkiOM6Ne79z6O8QfuAr3D1cNeWOv
	 nPzcirxdC7B8feGYDwY4z+C7DyiGH6mM6Q8Tr/HQ8qP0y4YVod1qALhuh1xZYDiEky3EK
	 lpDCJOaKns4TCrsSjPTaf4djYjpBiJ/SLJPi8hJP+8Q7It9tCGgK9Vn0pRS87SzCm1bEY
	 O2PSJ2gmRJyAX8RD8FscB3sVy6lLx/4kVjlCV8T+w8eH/5dX/CBci0a28S+sgMPBe0Q==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796012316;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=486jormQRuFJVH/mwtC8Ln3TDZmtvTkn1ySUt/eVMpE=;
	b=lRf6wv17I3IKOqpDLqqfUVvbjrD/x9oyywfZUFwlaVqqDy9EvIodp/xH69ms60ejCc/j
	 VI7ldsO9meTJ1EX1f88GpgwvoKLgvtgJXZSudn0cAlH0MT5L91VY4BJR3EBFxzv35ZDhU
	 atEK7iG1l4WOxzfl6s11S8o9DsyBlyLSPyVpRr4UohdEDEiZs5+u88Mdm9smGArcMiXVC
	 8D8qsYD4YzZkuwn7TIl1AMPNDXfT6TlHlXQR6ukhjdNDb34hOlEWzXjCVP4ZFsJ67W6rL
	 Jx6WueWcnhcQhr3mX5gvFoucaH7GFpVGm4tT74Rgq93XZ30KL2yro6P5M25BpMVNiig==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=HJjMSRGA;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.46
Received: from mail-ed1-f46.google.com (mail-ed1-f46.google.com [209.85.208.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5996D606A325
	for <linux-scsi@vger.kernel.org>; Mon, 30 Nov 2026 04:18:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5996D606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=HJjMSRGA
Received: by mail-ed1-f46.google.com with SMTP id 4fb4d7f45d1cf-6b87a1a2babso18642842a12.0
        for <linux-scsi@vger.kernel.org>; Sun, 29 Nov 2026 20:18:36 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796012315; cv=none;
        d=google.com; s=arc-20260327;
        b=S/ZLQWqrHBogwE9NSNu8EjakUwfaSMgUt5e5MlM2fGrmEICMRp7zO2FE5UYKg7bM1Q
         12DaYp+qNKhFQMivXP5HhOJN4Hos17oHLxaQ+w1PzidV3EvKtN2783tzLGC0yWbhRHMm
         EOxs8W3CdRGnNyCKXoDbN0OJqt2pSEms2x5gQk1bewivxwihqWh12Mnsws1V+WgeoLIt
         XO6Pi32g0YRnT07M5wj5hSHq0zUBwKYTmJLxZurcH4hHea2rIzP3MTNDcB1K8AnzLUd0
         woQ+3tAcz7zY+UD7/sqdkdtgp7SWd0J7vR/JE+TIy/8Is/fR4GNtEFh6MMW/ObHiAUqI
         sH5w==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=486jormQRuFJVH/mwtC8Ln3TDZmtvTkn1ySUt/eVMpE=;
        fh=KB2GMfIpRfIdewvS9GmQy6UnQHMLqc5WOV5r9EimciE=;
        b=oWUWX2JSSPQDS7dpdtS2D+Bp/eagcAwnbyj4ylcGxKXSgjdgglUM4A+SsYLBzoOqsy
         W1/uO5FGOs7l+7lLhRIovQlSrHK+F8kC7rXbfoPSao7awT0jxNIAqJdqubouhQHMqyhf
         9TSNL3rFGfz4NEA3RnNw8rw3F8ccMddZ9SY7etEktY94RjEUHtBJsW0+2sXA9SVg3y2H
         +OEbty8LAMonOW0XU22W3JcPUTVJXaXRzC8/GwqMl51oYNyfT3m1ZHE3YVdEKoadAuQ4
         FHmFlmF6Kmzn1CfYE1RI5MOA1XqFIQip0NHmggtu2hS6sNUUoE9LYzFnxln4hzIeTfqg
         OLOw==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796012315; x=1796617115; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=486jormQRuFJVH/mwtC8Ln3TDZmtvTkn1ySUt/eVMpE=;
        b=HJjMSRGAchwlHoQ+9FWmYCyxA8nOCYQ0TEVngor7h2J40EIz9zMPFdVUlIeATAdWT1
         pXFMlZWdxLJ1pNKYfOmR7TeIfusXsJErWSiSXVZQOVajSg6MyhEbZoZyo1mYuQd4GCXE
         d32rHAwxMmX3PXpw0sA+YqK1TiCKyJFCZzzu0FdbuL+M80s6I9Atccq1A2EUVNop5hWs
         ffwSoI6Y0BqAykxwVg5HxmrxSZnVbV7gYZs+dNAfw3ppREjUKljqKrKdm4WERSzcLF6I
         EFlVpdZNTEKudil/7k6Eq7oj3jYFcqPqd/s1kEYFNGJPrWxlUarJeuJhY2HD2lphTgi5
         uBTw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796012315; x=1796617115;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=486jormQRuFJVH/mwtC8Ln3TDZmtvTkn1ySUt/eVMpE=;
        b=teNk1AORuCSNeYZtXu8hxd4DojghZBMLbNlVPNCgr8WVdp4OOs6TyKHusGg9JgmI5H
         pzyTCAxoJDj0wU6zag8jODfJYhUdE930hg1e8QmhTjVp8oMq9mlpuyVbHhbe/Mekj0jY
         4/f3aAPu6EUjMLOE9zw5U0vfnPcId6YiI0skyCR9qN9/7TWkGA5yz/rYwqFxjh/EWRKa
         3FwWLtYRt4EIpOvXT5MW4aN+26K7Xt7GaAJeiIrX6llTu5Xc9MpOwclLeFxxaTZJSS0X
         Hev9QC1xf6eOH+NJH8e2O7fcBjN1De1xBG74PCUexSlApw2FM9T0ixq9D+sDd0ThzxCo
         prIw==
X-Forwarded-Encrypted: i=1; AL+hErFPHsLVmKv0KkhS8jxyLw0g+8Z8NBqEkkmI4CkaFBFjXwdt0DbGUIwrPNP0somFuBasTVrrD/CUYYKW@vger.kernel.org
X-Gm-Message-State: APuU4Z9PInrnBnz8LzEwMW5GtSZI9Zrr7m9RcPtRm8o1kLZiT8pY7zFB
	soBLj/viSJBeqp4AZJVktoXY8G0HcvBcW5wGyUBoZLen3R4Q2yeZH8a2pjka73vPFwdTPsQ1Th/
	La7v1ulu64fw68X3BVz1AAU5bA/d28A==
X-Gm-Gg: AZFdTZdQBJ4YPxE1ZOJ2aqQyGEZA111nXhJeOc4CiJl79G5lghn3VVuCNqm+mUtRF07
	D3aJzVOwbW71srVeHw4wQAwpBlRdGNKjBA8VMP0l1ds0Qz1YStOU0L8l1NgOmdVE+kyQKdZr6t2
	g57ynm6eJsZ7ZNh0UvN8mi3U/kGiq6Yr7qfsPMg1JMdoPsnd7Cub7CKWzoaVoWtdWI0uHVaK1OO
	pxJ7l/+C+gJeV/qP3zUe11enpgloePd6ZMcVAoU27fDz3mNo49JYqbrHvl1KJBtaVHTSO5wxzk+
	pEQbyzj982X1VgLoHeqViUGbR0hYGPGPh/csT/6yqi8sXToFcbs7878EpN972vDXwpaFtBL14wQ
	+XYzVXokXeka7hpogg+LIf30Tjrd7X/BxAiOYBtajAUb9+R2fFiHyBuzyz4gFT1lSui2W7XL9/X
	rmcOj+gBs23jQYf7Y/AcS1+xqRGk7tB4D9tGUpT2PXkZ0ZnOIp2jI0mBZVAutkf5JvSY2F
X-Received: by 2002:a05:6402:c88e:20b0:6bb:20b8:3c4d with SMTP id
 4fb4d7f45d1cf-6bb20b842c4mr8674367a12.5.1796012314542; Sun, 29 Nov 2026
 20:18:34 -0800 (PST)
X-Mailing-List: linux-scsi@vger.kernel.org
List-Id: <linux-scsi.vger.kernel.org>
List-Post: <mailto:linux-scsi@vger.kernel.org>
List-Help: <mailto:linux-scsi+help@vger.kernel.org>
List-Subscribe: <mailto:linux-scsi+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-scsi+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-scsi+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <CGME20261125105614epcas5p4386cb5bb9966904c9ac38382eb6c753c@epcas5p4.samsung.com>
 <20261125105516.2160670-1-anuj20.g@samsung.com>
In-Reply-To: <20261125105516.2160670-1-anuj20.g@samsung.com>
From: Anuj gupta <anuj1072538@gmail.com>
Date: Mon, 30 Nov 2026 09:47:57 +0530
X-Gm-Features: Aa3M54r5nqdgBg54YVIfrF2TakjI8gV7VDikd5hYi2sGXDT3JlecKKyglnXmQBY
Message-ID: <CACzX3AvhUYZ_QbrCsP94HnZikSCZ0Tyh82WB_DZ+tnOSNLipzw@mail.gmail.com>
Subject: Re: [LSF/MM/BPF TOPIC] io_uring dmabuf storage I/O: next steps
To: lsf-pc@lists.linux-foundation.org, linux-fsdevel@vger.kernel.org, 
	linux-block@vger.kernel.org, linux-scsi@vger.kernel.org, 
	linux-nvme@lists.infradead.org, io-uring@vger.kernel.org
Cc: anuj20.g@samsung.com, axboe@kernel.dk, joshi.k@samsung.com, mkp@kernel.org, 
	brauner@kernel.org, jack@suse.cz, viro@zeniv.linux.org.uk, hch@infradead.org, 
	nj.shetty@samsung.com, asml.silence@gmail.com, tushar.gohad@intel.com
Content-Type: text/plain; charset="UTF-8"

+Cc Tushar Gohad
