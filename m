Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.44
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797990996;
	b=zjRBiTPOoQbo0B+Tq+THhvcdMplDZR/NT77TJzj9XCiFNnzIfJX/QcJx3VyEM8tD1P7N
	 CJd1Dp36ttMuQ/jQHkWibZEZQZ0AtiGNNTQW1y5VAQ6s1akU+lk4yp3vMW6uD6U+mJ7Ji
	 fWV74jt6yXCDTfnSQp4i88VyP+ekZWnD0pLgmFN8gmVvTM7lcFeOK+n+FlmDYb6wKDtBR
	 q014EKJ/G53EX6NmapTsK9bwNmojdNzZDrnr2t2+4Dl6kQtBUIlCMopoj1LHgvtyc0rVg
	 6v1i83pyB2Hmax8mvC5lHzwtgAWeK1xJioRT1ej9phHIJs+6lqAqFQs2DulneQmGuDg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797990996;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:MIME-Version:References:
	 In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type;
	bh=JESgnMVlHomOOkl2t7ryefKCYqZHS0+auo5oC8Y9y4I=;
	b=ZpyYzHBGZ993UJD8H5/HF8jWLb4Oqee26dcYWm7Q5/OY4X4I9JXIOkImT5mqXSzs2HPF
	 ET/TxdbYXm3L7LE4NgUotZxO1wPhRtdePe2jevl7mEGHc9QPcNIgOoyjaCyb4R/Tktm2R
	 89eLuP/Qj2jnM3ErW/ZD7MTDKCokhgcqmfXaHxA01NEoVdpZqr6yFMMVyQME29iR4pE5A
	 A6zpqoR4g7SHVT8GWXl0XERzMarfPOV4rbKB0sGr6bG6A5gtDflQtDTaGJlIHyENCdkUc
	 An61h+uyO3ybY0hfE0CZefn3kyN56JHEd9tKi2s3tzwzKizLIx56aplGf9FEgXydAFw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=DKEZxYU6;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.44
Received: from mail-ed1-f44.google.com (mail-ed1-f44.google.com [209.85.208.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 783D8606A31A
	for <linux-scsi@vger.kernel.org>; Wed, 23 Dec 2026 01:56:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 783D8606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=DKEZxYU6
Received: by mail-ed1-f44.google.com with SMTP id 4fb4d7f45d1cf-6d155ead749so19033a12.1
        for <linux-scsi@vger.kernel.org>; Tue, 22 Dec 2026 17:56:36 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797990995; cv=none;
        d=google.com; s=arc-20260327;
        b=J5ifXKyE1qfcUX2cqk0NDZUlxa/YruHV9ovkOyD+ChWJwaNTTtsM5CXBgh0+93EXCk
         y6GBnfwhNGT30ectWgONgItmo9BF6d56osICljzw2yXc8SggeTCIJD+XdLUYwVk/VSny
         NWlTbBY35D0NIIlVvg5WiTLhiCP3Hyhlp9iUDgNFmxLr3j/8OYfe0JXl4bx8w0HPVEK3
         v5T9eCNoRRqJWXTbFeC5jmSRSIFkxek29zsi+BLUOERWvqHJaxokMFYoi4DTZfyGT0Vb
         hmjD9kz33mGi1cxGgde2LywHayY3qq1Mklks3EUpzen0foGHXTtXJkRMo2Ka+7/4ZFSg
         pLAg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=JESgnMVlHomOOkl2t7ryefKCYqZHS0+auo5oC8Y9y4I=;
        fh=gUfsL9ppqjROwdjOOpA7gVU01au1qshFQ+BhECdF0Kg=;
        b=P9nrPVgeawCue+QwHrf5DtjlFVWruU5lBfnd4CcbiMFAGWywPqWZ1a6CRK1I5bMtPQ
         lmbOQtFNpQcss33Tn+9eaLSEPYS9oZm7jow1cnIcEkNH5aEC/LuGelBPGwBz/sAWzuKa
         psJW8LuQdp4i0WfuLZzTYRhSmYzaSopUCwZ4OIoOVJ5f2jW+cOt8hatM82R2mih6FCJs
         13kjT2Ucmjehzaz2IPiD2v1ctxQWBskTs1+5On91la/A1AsTKZDZM11gxxbufyJgWBVU
         vnagQqApT1D4e2w9vvyI2ungFkaM2BI0HcCG2PEJ0X6Kv1Yi8bpjuF1hodDjntJirlZ9
         4vHg==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797990995; x=1798595795; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=JESgnMVlHomOOkl2t7ryefKCYqZHS0+auo5oC8Y9y4I=;
        b=DKEZxYU6ie84QCvaX9VYMmKRj+0o1naB23MWHVket6VgMkCZiL+hYUUQLHJ2W9ciX1
         kIfBSJmEpRZpgedn+6Q/NbHITS8svtRfSUvEog4l7NArmver86kHtUqZ6m5B+WPEcTFH
         mnaE9m0mecpbWPsL6j0knvzPW7Ho/rLZAU0+eLsX7OJah8092sDS+w0no2CA3n2DtEwB
         n01Zmc0F20F5QO30QsPWwyHFJG1Xvq80EN/W3aDJuPC3ekmAIdEILiwBVLer0SDiLACX
         lm0v82b5n09AnepxJWHSUftsrwuk6WJSDlCR3XqyjQ2i2JDuwGSRFIYn1gqWVzh6S9Ps
         UoCA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797990995; x=1798595795;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=JESgnMVlHomOOkl2t7ryefKCYqZHS0+auo5oC8Y9y4I=;
        b=YcgTFbq8otRCvuMMGnpn8r0xkOl7zs4KxpxHsnYjeLxCV5La3/loPZ2igBNQp/3Ujv
         w29fOnV7Sh5KxvbousFguyl6vs9WCeNQBYopRcml0sYNS3k/M9uLw63NKdy9dHVaciF/
         WOxb9t1Ol0i6k6nR7TTU5aPEi2K3ScVsIxnpfjq/4nCWSFujbgU4YvbYOkFufFaT0+5y
         lxoDsI6Yo3e427YZ93BWSFWoiXMan2g45jSzdNgKnV6KCy1nx/KwsoyBSa4UpE9mFnfi
         ZMlz6NFX5MqUw1KqFtT7qqXZNY5Xhz5hsdCylQWjagX0f0FXYLKjDdM/FxIGijkq/pBk
         P0AQ==
X-Gm-Message-State: AB4q+uE0gOjjBaOJjSJ2ujDVs6BqY+PJ6RNfD3k+7voDb5D3RnYDw0g/
	Am6McC3ZLtAS6HMcmwb2jT15JxNc11AAYcVdLFrvn7HAsWB2c9aIGM1KVLYXojolhDIQ1/GQAP0
	9+Mo7xouflQyAAu9B1Dvk+I+pIrnRj3CgONIoXySyWzZNlJg3HGuC/gDg5+4=
X-Gm-Gg: AZFdTZcCxSwFA6oyHjZt9iDNZFTzJiqImaqkdqGQftReWdoai4W0fpTJD9/n//OYmTr
	0YeD83R5BVq8iXqFTyQk3YJr9we1yquD2BKQueeklVCMFqmbzbKnriMT84sb/FsNKW4Kc03rkaV
	P3oZGLfLaOd5aemyB9MdntZnGASsK2kb8lSQNh4JJt5eM3ITIAiYrj1yWr+E+m0FlGv4bCkSo80
	+wjTu7qbYMIryZbPnwlU73ScUCcz3PP57urk/MG/iCzEDrfrzCU2lGtqFVGy1/4YScbBCtrqPiu
	Ht6uTPmc2k5+fwBLhOausQuMqkvvgXKPr+x4Uj3FhvB4fJcFaQSCGGu13EL/Qf1O0EyLVbbCrlA
	ubQftUBdhJxO0eCPqy2phzwREK0LPFsxN8Urbf1OGsB1O20J7Jw+K5eXRJHx8vfM30rBL5zwYLL
	704C8=
X-Received: by 2002:a05:6402:a393:b0:6d1:8a59:ba57 with SMTP id
 4fb4d7f45d1cf-6d2b2e31bb4mr81026a12.17.1797990994497; Tue, 22 Dec 2026
 17:56:34 -0800 (PST)
X-Mailing-List: linux-scsi@vger.kernel.org
List-Id: <linux-scsi.vger.kernel.org>
List-Post: <mailto:linux-scsi@vger.kernel.org>
List-Help: <mailto:linux-scsi+help@vger.kernel.org>
List-Subscribe: <mailto:linux-scsi+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-scsi+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-scsi+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261222122110.689729-1-powenkao@google.com> <20261222122110.689729-3-powenkao@google.com>
 <sashiko-outbox-284266@kernel.org>
In-Reply-To: <sashiko-outbox-284266@kernel.org>
From: Brian Kao <powenkao@google.com>
Date: Wed, 23 Dec 2026 09:56:23 +0800
X-Gm-Features: Aa3M54qI9C3DX4rFAgGNI2k6o2HAfR-yGQR8ElIa8h5i8FgiU7xZBJ3LS-R80j4
Message-ID: <CA+=0d2aSd4p6p4BHu17W=ZpXXS9+Wp1jOSf+U5fV+fOHat0zEQ@mail.gmail.com>
Subject: Re: [PATCH v2 2/9] scsi: ufs: core: Skip MCQ CQ polling in EH when
 HBA is disabled
To: sashiko-reviews@lists.linux.dev
Cc: linux-scsi@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

On Tue, 22 Dec 2026 12:35:05 +0000, sashiko-bot@kernel.org wrote:
> [Severity: Medium]
> Is checking ufshcd_is_hba_active(hba) sufficient to prevent polling
> disabled MCQ completion queues?
> [...]
> Checking hardware MCQ or CQ enablement (such as REG_UFS_MEM_CFG
> MCQ_MODE_SELECT or REG_CQATTR QUEUE_EN), or tracking operational queue
> state across reset and ufshcd_mcq_make_queues_operational(), would cover
> both HCE == 0 and this post-reset window.

Pre-existing issue; this patch does not worsen it. This patch fixes the
HCE == 0 case after link-off suspend; when ufshcd_link_startup() fails
with HCE == 1, fatal EH runs ufshcd_reset_and_restore() immediately
afterward.
