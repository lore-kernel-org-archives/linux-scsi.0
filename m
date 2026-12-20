Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.160.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797792851;
	b=Tc9rzeEcs+71zadK4GFcYMzASiDH11aL2TQHp6VHgL2v27/RxKynCVuNRCxHiCDsxt/P
	 3cs87JOMBRD8PzrpDELPsWgR6JTx5CZHJzKRgLXZNjtK1LlqRNbD7lGrl+v8hm+eKmniK
	 XdW0K6X2MNSFNZrgzBiv+7BQbIxv5VnuWRhyLOyxh2FUxLQQzRcN8xYwdYmbEVqxB373u
	 UXMhn9LshWxEhIm16CMECxAejw2S2PbeYXYN0s8Kz8cABlX6HGgkuFAnQwtT3Om/INcKP
	 NPpJuEKOX9cebqjHpplX0ifMTQ6uMmYU2flTZEdqZGgx5DIWvn8UnAQYQNgX19c5HIg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797792851;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=BQHm5HxHehWUxZg2Z5Rssj1uQBslLI+Qr+iV7rYGSO8=;
	b=voz1WHcUTGM/OY2UW3JDDjQXuVRgOTsoMTEATrECSHuhj79tqdyvR14wD55RRM2T9944
	 h6FqH8exynJN2BPsWlr1Dm15E/LJpXYKbcNBzsG1lLzlXbRBgdcz6uVBi66MqAV1fYukz
	 bCqunRrtCX/QvzP3Brpe8JjTEIlwi+j7NcEFCvvwiXZL/3OFRLltXZbeg5VqaGT0san2Y
	 7rc6nfFe1r5xmFrOwXcGWmH0gYjLkzez40FOPP7fsSJakFb6HgrSrnphA+Nl7DlA/ftpQ
	 KEAMa6scsl83zN5aBrj9WI2Ifgznr1XbHbChxzl8wswfGYpzXoT//ufkALBRdqCUsCQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="H7O/+24o";
	arc=none smtp.remote-ip=209.85.160.54
Received: from mail-oa1-f54.google.com (mail-oa1-f54.google.com [209.85.160.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E551E606A32F
	for <linux-scsi@vger.kernel.org>; Sun, 20 Dec 2026 18:54:10 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E551E606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=H7O/+24o
Received: by mail-oa1-f54.google.com with SMTP id 586e51a60fabf-5135716de3bso664958fac.1
        for <linux-scsi@vger.kernel.org>; Sun, 20 Dec 2026 10:54:10 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797792850; x=1798397650; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=BQHm5HxHehWUxZg2Z5Rssj1uQBslLI+Qr+iV7rYGSO8=;
        b=H7O/+24ojHXlFCcvP4YJSGU+Mj3xIzdeovwoIVmpDJcIhjlWIOv0l9JFF6qWHfwlo5
         pztqEgfkLom3Yb55g7p72gOd4q6OerM2I1xSXYsw84ANjA/1A7tExGdlbKl/Eu9RInnZ
         JJ4fmfe0XsUK9SYzNqsgS9UMX9bkT10gN60jLdQAmcCybuOIzE1VoquBzCVV3KSVxHyg
         h6q4eVtbnj/fUjNXALdG9NUwBjkWeDCxmKSxrGoyKd19vtOMfsu6k8Bq+3Slc66mFI6C
         sknxK2zRabyK7oUkhcDijjnc4+K5qQHpwM0G0H7rucLnCbkKW5I6NGXD3H0znfJw0yJA
         DC7g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797792850; x=1798397650;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=BQHm5HxHehWUxZg2Z5Rssj1uQBslLI+Qr+iV7rYGSO8=;
        b=Whr2FcZbsBD7joC+HeEmLmpiE+4woAmqLJUP6ZsDN8oPTCnGlJrKeKnMgfTCq8xFVh
         ttKPzH1tfL41uYZ6As34VOBZjNdRhANnkjuw1FsetxbqcXUS7aqrTir9+3X7Pv2zJedX
         33X0QnCRRAqL9UybJhw4cl56IFG57r6PO/HKcKarb5YboalaV0509uQBFtVfNcCmdar6
         wh796wuzBj+hzpMbtihJlAFpvXKEEuLd4FGpcMaUePOGn9MgqBGct9x1FGrqHpU4UzkR
         Ap/7YBOeuneNG9xK9WL2Lzim15Nv+SXLlQ41UQNM6kriPKwhnnsaPeS+eVOULPAlBS/H
         6v4w==
X-Gm-Message-State: AB4q+uF1yTBYoVQwZIIcheyW/89LLBGjweRO6a9owIauzDuGMjUQBsAx
	x8iAKYsS+S0M/lCPQMkR3bWceoNMQqSwd3lTXve6SyeRs3xVdajK72aG
X-Gm-Gg: AZFdTZfYaN2j5/1t7tLhWp/BBlvUsHjthXC80vCCzaHEA/zBf+LQKydsMCqlqrnENmb
	ew5u15yuE0b4tGveVm58RcfiT9fHAbtJiPhtJ65UFd0VjqlKt+0gFOmQs2J3HdPY+7V5jEvE9+W
	CwpucDX+rGDYlJk15lhrnQsO+iCZuyqUrHcCXiPYrUc5/pT+vltCe9Wh3LD6barOW4YeoeGCImP
	r2lZjeSrNdDoMURPLWFljx9HZARMTX5XH1rH97gIi++guCSnyo94gYMCLX06pUeo4Kd7Ed2g1uh
	Tmybx5ogMU3/0mnmGGJ+uqzhVnMk4Hkowq7cDA6YnFGxEgT1qx3AyAeXEAVRvcVJoHTLXgfOO/v
	1GGqWmEcjafkoSpVH1e0jol3tFinQXrNmbT1dmTI2f2vK/5rZETEumi+Wa0np41Y2nEYxhGzA3P
	wKU7J+gE/20K2CsY5wmNv2GHKwMXqkOc5tScSJmlO2eYjQhS/dVH3BNGeu9w9xcuNyn93lhh9dC
	60kpqZk+mwjSVWAT3OwYgDRZl4CheYqPcyZ4j4QRhYA0LOfE/xbgUwQVmfeBs2wlq0cgRtbUKqh
	uU3i4n9nQAuunveAbyguu/PhKC3y3HbIVF5+xBPrPqED0ib1pSBhptodhXlnAbeFZL13ZhRtGJ9
	OfG85sLEk1IM1FyT0/4MZ8kiQIkXy+Sk+7+i/y2g=
X-Received: by 2002:a05:6871:c017:b0:494:116a:b0f1 with SMTP id 586e51a60fabf-5126c7effdamr3861822fac.21.1797792849739;
        Sun, 20 Dec 2026 10:54:09 -0800 (PST)
Received: from Ai-Server.localdomain (131-193-35-125.cs.uic.edu. [131.193.35.125])
        by smtp.gmail.com with ESMTPSA id 586e51a60fabf-5120a18a2dcsm4641972fac.9.2026.12.20.10.54.08
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 20 Dec 2026 10:54:09 -0800 (PST)
From: Luyao Bai <bailuyao1997@gmail.com>
To: Satish Kharat <satishkh@cisco.com>,
	Sesidhar Baddela <sebaddel@cisco.com>,
	Karan Tilak Kumar <kartilak@cisco.com>,
	"James E.J. Bottomley" <James.Bottomley@HansenPartnership.com>,
	"Martin K. Petersen" <mkp@kernel.org>,
	Arulprabhu Ponnusamy <arulponn@cisco.com>,
	Gian Carlo Boffa <gcboffa@cisco.com>,
	Arun Easi <aeasi@cisco.com>,
	Hannes Reinecke <hare@suse.de>,
	Lee Duncan <lduncan@suse.com>
Cc: linux-scsi@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH] scsi: fnic: Fix error unwind order in fnic_init_module()
Date: Sun, 20 Dec 2026 18:53:59 +0000
Message-ID: <20261220185359.3912264-1-bailuyao1997@gmail.com>
X-Mailer: git-send-email 2.43.0
X-Mailing-List: linux-scsi@vger.kernel.org
List-Id: <linux-scsi.vger.kernel.org>
List-Post: <mailto:linux-scsi@vger.kernel.org>
List-Help: <mailto:linux-scsi+help@vger.kernel.org>
List-Subscribe: <mailto:linux-scsi+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-scsi+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-scsi+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

fnic_init_module() creates fdls_frame_recv_cache, fnic_event_queue,
fnic_fip_queue, fnic_cmpl_queue and reset_fnic_work_queue in that
order, but its error labels release them in a different order, so most
failures release the wrong objects:

 - recv cache creation fails: destroy_workqueue() is called on the not
   yet allocated fnic_event_queue, a NULL pointer dereference.
 - event queue creation fails: fdls_frame_recv_cache is leaked.
 - FIP or completion queue creation fails: with the default
   pc_rscn_handling_feature_flag, destroy_workqueue() is called on the
   not yet allocated reset_fnic_work_queue, a NULL pointer dereference.
 - reset queue creation fails: fnic_fip_queue and fnic_cmpl_queue are
   leaked.

Reorder the labels so that each one releases exactly the objects that
were created before the failing step, in reverse order of creation.

This was found with an experimental script that looks for error gotos
whose cleanup chain releases something the function has not acquired
yet. We wrote it for a research project that turns review feedback on
earlier kernel patches into search rules. The hit was then checked by an
AI code review agent, and I confirmed it by reading the code.

The path needs no adapter, so I tested it in a QEMU guest on
v7.4-rc7-58-gdb76e4b3b62c by loading fnic.ko with the N-th allocation
of finit_module() made to fail (fail-nth), for N = 1, 2, ... Without
this patch, the first load in which the recv cache cannot be created
(N=389 in this run) ends in:

  fnic fdls frame recv cach create failed
  BUG: kernel NULL pointer dereference, address: 0000000000000128
  RIP: 0010:destroy_workqueue+0xd/0x350
  Call Trace:
   fnic_init_module+0x46d/0xff0 [fnic]
   do_one_initcall+0x67/0x2d0
   do_init_module+0x5b/0x230

With this patch, all 507 runs up to the first load that no longer
reaches its fault complete without a crash. 258 of the loads fail, among
them 8 at the recv cache, 27 at the event queue, 14 at the FIP queue, 14
at the completion queue and 14 at the reset queue, and none of them
leaves a slab cache or a workqueue thread of the driver behind. Not
tested with an adapter.

Also build-tested: x86_64 allmodconfig with W=1 and sparse (C=1), no new
warnings.

Fixes: 8d26bfcf1d2e ("scsi: fnic: Add support to handle port channel RSCN")
Fixes: 0e07baae55bc ("scsi: fnic: Use mempool for receive frames")
Fixes: 5efdd5cf9281 ("scsi: fnic: Add the NVMe/FC transport path")
Signed-off-by: Luyao Bai <bailuyao1997@gmail.com>
---
 drivers/scsi/fnic/fnic_main.c | 10 +++++-----
 1 file changed, 5 insertions(+), 5 deletions(-)

The fix and this changelog were drafted with an AI coding assistant and
checked by a separate AI review pass; I reviewed the analysis and the
change before sending.

The test program used for the reproduction above is not part of this
patch; I can send it if that is useful.

While testing I noticed that fnic_cleanup_module() does not destroy
fdls_frame_elem_cache and fdls_frame_recv_cache, so every load and
unload of the module leaves these two caches behind. This patch does
not change that; I can send a separate patch for it.

diff --git a/drivers/scsi/fnic/fnic_main.c b/drivers/scsi/fnic/fnic_main.c
index a19c0b0d812d..44a3978d2d20 100644
--- a/drivers/scsi/fnic/fnic_main.c
+++ b/drivers/scsi/fnic/fnic_main.c
@@ -1521,17 +1521,17 @@ static int __init fnic_init_module(void)
 err_pci_register:
 	fc_release_transport(fnic_fc_transport);
 err_fc_transport:
+	if (pc_rscn_handling_feature_flag == PC_RSCN_HANDLING_FEATURE_ON)
+		destroy_workqueue(reset_fnic_work_queue);
+err_create_reset_fnic_workq:
 	destroy_workqueue(fnic_cmpl_queue);
 err_create_cmpl_workq:
 	destroy_workqueue(fnic_fip_queue);
 err_create_fip_workq:
-	if (pc_rscn_handling_feature_flag == PC_RSCN_HANDLING_FEATURE_ON)
-		destroy_workqueue(reset_fnic_work_queue);
-err_create_reset_fnic_workq:
-	kmem_cache_destroy(fdls_frame_recv_cache);
-err_create_fdls_frame_recv_cache:
 	destroy_workqueue(fnic_event_queue);
 err_create_fnic_workq:
+	kmem_cache_destroy(fdls_frame_recv_cache);
+err_create_fdls_frame_recv_cache:
 	kmem_cache_destroy(fdls_frame_elem_cache);
 err_create_fdls_frame_cache_elem:
 	kmem_cache_destroy(fdls_frame_cache);

base-commit: db76e4b3b62c3466ba829ce49da26324be6ae1f2
-- 
2.43.0

