Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.176
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797983203;
	b=SLeRMABuYNWio8UsiaEV6qcGh2iBgSpWbT+SoF3Xubv64OCAkh+Kb4FM73ge2KNZjOGJ
	 Foc4Y4A2Hfp/YTQ/GmVnWXcQ+d8sRrcg4wWyT05E5wjwxKqotHomc8yzwwbev6LJjFmqc
	 Wld+RnuBdYxxcfUAddB7NicPGcM4cgaZHNsPhRJSiSaPPXpMWKrpMcG8B719RLcCi/dhJ
	 QOq9q/ZNgxnhGzW3I6nW5Yr+jsjdBxCxSZEiYt0u8ikg8Wq4pcEqNJT646AeQj/2F/mf6
	 ss+V2zbdOR1PM7kTJGiCTskT5x/qdJOHvZ/+PwBaNhVJlXEF8xbfKlguZFiTHB/eU3g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797983203;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Sender:From:To:Cc:Subject:Date:Message-ID:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=eg3FgpiO0mnodh7Q/jsfHwukmq9O5wbOYH7/OrIg4eo=;
	b=X3cgHCF8QaOYyUWe2zR/Pm000CzaihH4a77WJyx9Kz+xPaGM1oQ5lTYKmtXebEkThtM/
	 +GGPuewXHpNGDrKQ/hkrnFSz5HZW6RSmVN9LYV+XAp6aDNCnASixX1XnVm56FlnBI6UgD
	 TQiHHJHl0iky17yTxKzLL1wdz5AMoH4b2iEDBLK+DV0IoULEDLQyIsLgVVAOSz/wo1mFh
	 gzDTQpCkwTXydB+NrnydmYexhMsK7BAUae+J+3G3fsJ2aD2ZEbBqGnJRTn+3L9sD6BBHR
	 0jpUt6PI6cPtzpKL1bWlozNgECbcC2uUEbE/BO25yXFj+09Cgqv2G1xmtakvt+ifJeQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=jWyLGXJr;
	arc=none smtp.remote-ip=74.125.82.176
Received: from mail-dy1-f176.google.com (mail-dy1-f176.google.com [74.125.82.176])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 74D6B606A336
	for <linux-scsi@vger.kernel.org>; Tue, 22 Dec 2026 23:46:43 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 74D6B606A336
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=jWyLGXJr
Received: by mail-dy1-f176.google.com with SMTP id 5a478bee46e88-38a3a7cb097so2559745eec.0
        for <linux-scsi@vger.kernel.org>; Tue, 22 Dec 2026 15:46:43 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797983203; x=1798588003; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:sender:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=eg3FgpiO0mnodh7Q/jsfHwukmq9O5wbOYH7/OrIg4eo=;
        b=jWyLGXJrX2bJrJpQTHLZ7kRtt/rZaeRINEzEm6/igI8QppSq3yjhU7D9X8wpd7ycNb
         Eoqdn7OeL5TycxCQ4EH36qDHKlLDiFj4Wqlp/Q9DLfdAFjeitJSWYTELkJ2ZJu6gG81r
         WptjGGluiXdy7rcELNE+8xOXJbWlxvqq1rmHInwdaGFu8sIXNk2Mv3usJXR6xqmb0e0q
         iK/CFzcj3V3aT1c3go70U48nwJhion2zAblUWoGsX9FbYvYQ8vN0V8IVzRK7iUMK8d5n
         MPMQGq2rUWmdRBKebP3MLO9iXpFOo3LR7CtvVPqW9Y2czMeJD+qIPD1syelx1wk2ivw9
         1kmg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797983203; x=1798588003;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:sender:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=eg3FgpiO0mnodh7Q/jsfHwukmq9O5wbOYH7/OrIg4eo=;
        b=Ddbl+2OM3fscyAuxtaQcBIZmTdbhqT23YWCu2x3ggKDcnmasCEnLITnnJXQVxhMu6F
         Oo1pByNGn2MUTpXLDvgrWN3RKhmmbmokv8vG/sPdwOIQDY//EISwQ7E2AkIjrpx7y5Gd
         IgvJrBXsm2lU8CnhkP3DGLHi96zYxfQwTa8eNQK6lUKM8Ky+AMcOfn3bpMiozowsSdkF
         2vIePPsQSBjDU1YqYx59/k6pueDdTLt+e5ndJS2UUYldStfi1vvVVIOKgTaBEbwydO6t
         oljeCAtYfG4AGZXt7FoQ5b8CUAdG3oaqHAJJmiRdTmBx5gkwnJLTLPmNPjWjfCgdhF3O
         TNtA==
X-Forwarded-Encrypted: i=1; AL+hErGq+u2PDTTQZaVXigKCYyp5wuNBCkabMa5BW3owYapwQkGAgxoR5hS70GBgZw3gUVP4/onxsYrdyjlR@vger.kernel.org
X-Gm-Message-State: AB4q+uFyJdEZPyxqHcK2w7kyWntC3TMaFIDKoUgawaq5uUUAkbhhBprI
	jNpgNUnOu4+KrVcUoil7ixAZ8/Ur22DkKkiTDgQ0o48Mz/zjhyer6wet8IU/OvWHXHHtOA==
X-Gm-Gg: AZFdTZc+EnY6oyPU4gp/5dDn2ZxOThDtR3twfGhs3TrDzQQ+QP6R7UGfevTJ7tRbwCH
	cJ0lsvfFzM0zt4KziNVkuUFJV8/kEXk4MTILSl1+CudJf3KfD3kKJFXdL38420cDqZUJ7O0B9iy
	49YIcrSxJR0TMDWCOhMu244qiGtQwOjFoEerYbtFVN7XFd4sRA2vH0UWgZnB0q6+cmPs7zN9Pzk
	uiW7foRcuzdWjumB/L7evPE7BkuOAoEZTDnE6gqYXHTth8JwKnsL7zw6kXBWiKHO5EizbkFKGvt
	9S85CwQUxFdjIw8vG9ti8z8r8Dc0v4hb2mV8yiZpVQRkFkdAbTzAaSy5FHBQudWlITWzQwqzpzR
	2balyQrCxVeY4yVFSuk9OkRcKRNu0g/t8+gNiQj2mTYFdlEcyPcaYqX067U21y7/DJRh3W3Vn1k
	4D+UY1ORdhMqiwrL8Mweq8mNwVOUBpFgQlyLVGdRkR4G1zTKVBMiNffktMt2fN+nh7tOGZYzGRG
	xQ5H5USka/89cmNoZPOVonVp+IaEKQoAdQdtwU1iTW7jYdEn3UStzMxwixMiHrZi1wyq+phIGb5
	39t18CBufjCot9BAVI3E6LQw490l8T2SyvRQBZRvRVL1J52xjx8WJ1gsv5iDc46rvbL4OGtfy40
	5IHZoXJvcMfksgwMWpTc=
X-Received: by 2002:a05:7022:b149:20b0:1c8:99ea:9d02 with SMTP id a92af1059eb24-1c9b76f8f9fmr3346552c88.10.1797983202355;
        Tue, 22 Dec 2026 15:46:42 -0800 (PST)
Received: from nb-x1-03 ([181.120.128.18])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1c15f6d75a8sm35176367c88.9.2026.12.22.15.46.40
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 15:46:42 -0800 (PST)
Sender: Ciro Iriarte <ciro.iriarte@gmail.com>
From: Ciro Iriarte <ciro.iriarte+software@gmail.com>
To: Martin K. Petersen <mkp@kernel.org>
Cc: target-devel@vger.kernel.org, linux-scsi@vger.kernel.org, linux-kernel@vger.kernel.org, stable@vger.kernel.org
Subject: [PATCH 1/3] scsi: target: core: Fix pr_kref leak on ALL_TG_PT registration failure
Date: Tue, 22 Dec 2026 20:44:54 -0300
Message-ID: <f859568c-c236-41ce-ac11-6581c2c2add9@gmail.com>
In-Reply-To: <4f331d3b-273a-4320-8b5f-6a9071298826@gmail.com>
References: <4f331d3b-273a-4320-8b5f-6a9071298826@gmail.com>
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

When __core_scsi3_alloc_registration() is called without a se_dev_entry,
__core_scsi3_do_alloc_registration() looks up the entry of the I_T nexus
that received the command and takes a pr_kref on it. That reference is
normally dropped by __core_scsi3_add_registration().

With ALL_TG_PT=1 the function then allocates a registration for every
other target port where the same initiator has the device mapped. If
one of those allocations or configfs dependencies fails, the error path
releases the registrations already allocated for the other ports and
frees the main registration, but does not drop the pr_kref taken for it.
Removing that mapped LUN then blocks forever in
core_disable_device_list_for_node() waiting for pr_comp.

A REGISTER or REGISTER AND IGNORE EXISTING KEY with ALL_TG_PT=1, and a
SPEC_I_PT REGISTER with ALL_TG_PT=1 for its own I_T nexus, reach this
path with a NULL se_dev_entry. The other callers pass in an entry they
hold a reference on and drop it themselves on failure.

Drop the reference in the error path when it was taken by
__core_scsi3_do_alloc_registration().

Fixes: 3ccd6e83df8a ("target: Fix PR registration + APTPL RCU conversion regression")
Cc: stable@vger.kernel.org
Signed-off-by: Ciro Iriarte <ciro.iriarte+software@gmail.com>
---
 drivers/target/target_core_pr.c | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/drivers/target/target_core_pr.c b/drivers/target/target_core_pr.c
index 059ba8a452..1b2d100c7c 100644
--- a/drivers/target/target_core_pr.c
+++ b/drivers/target/target_core_pr.c
@@ -854,6 +854,12 @@ static struct t10_pr_registration *__core_scsi3_alloc_registration(
 		core_scsi3_lunacl_undepend_item(pr_reg_tmp->pr_reg_deve);
 		kmem_cache_free(t10_pr_reg_cache, pr_reg_tmp);
 	}
+	/*
+	 * Drop the pr_kref taken by __core_scsi3_do_alloc_registration(). A
+	 * caller that passed in @deve drops its own reference.
+	 */
+	if (!deve)
+		kref_put(&pr_reg->pr_reg_deve->pr_kref, target_pr_kref_release);
 	kmem_cache_free(t10_pr_reg_cache, pr_reg);
 	return NULL;
 }
-- 
2.55.0

