Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=124.126.103.232
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796286962;
	b=yq5Mp2UIWiRTgQMLTJ6DQVkkik3DC2TojBsKtNIyAuyDdC4j0awkKp6evccLTU//hy1O
	 ffqZ/ecCkXi7RXb5vpocEv00P03TEM5nPkbKA+0IxSJqjMiQlnRlSLdeUubgdSOwOP06s
	 TTN+lv+SdQ8sXHxNBXyG55b02UmwtKWJa8z0Guq3QA2IRB3m4yQBIq4tnxqCI1w/MMy+o
	 WgmV9gHRC8tdkGY9Oi4015wQV/jeN+2Z9qtQUAxysAFwFUJVxKI2rWPFMN1v3am9fPw2R
	 k+RVG318NA1QUpic1J4Jdi9d1ioKr99rqMTt2e9RcVC57U9P4iHNejvJz1jzJImqzmA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796286962;
	h=DMARC-Filter:X-UUID:X-CID-P-RULE:X-CID-O-INFO:X-CID-META:X-CID-BVR:
	 X-CID-BAS:X-CID-FACTOR:X-CID-RHF:X-UUID:X-User:Received:From:To:Cc:
	 Subject:Date:Message-Id:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=4qy0oPcwAXXAANeJXh6QXWPl7vALGFsVvaeXjfMvcmU=;
	b=IsU+T0va6oZFoBPdGhYHK+K45op5uoObUoQT/ke6YjimgEGfApt1lyuiuZK7m7AoZirN
	 lMr9N4kML+mDIbGXoc2f4bIXfCpX+/KoiXTttAZdGUnze0kxXHb3ctFTIqjU/wP7mxMjN
	 LJnyydAQSNhDvgFPi4NgXLSW1ss+SsH1e1ZZ2uzc8qnLl7ocs7lv4ujd7mx4AMjBQTP+6
	 LBX0t1clAMxaX5ybctw9Ag08pR48otKFcSItivevuOrtAMkSpUAzXPxJZroYnXXiUwiUG
	 qPqfqIhNpQmBqF23ev1FEK4I1AjED6tsopHYjBCy6m65SegdnZeUcqTizfSl6IZi3Sg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=kylinos.cn;
	spf=pass smtp.mailfrom=kylinos.cn;
	arc=none smtp.remote-ip=124.126.103.232
Received: from mailgw.kylinos.cn (mailgw.kylinos.cn [124.126.103.232])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 86215606A322;
	Thu,  3 Dec 2026 08:35:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 86215606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=kylinos.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=kylinos.cn
X-UUID: 8c959396eef411f19a56ed5b684f684d-20261203
X-CID-P-RULE: Release_Ham
X-CID-O-INFO: VERSION:1.3.19,REQID:e5f8a686-498e-40a1-a1fb-85448bf67df7,IP:0,U
	RL:0,TC:0,Content:-25,EDM:25,RT:0,SF:0,FILE:0,BULK:0,RULE:Release_Ham,ACTI
	ON:release,TS:0
X-CID-META: VersionHash:7db8b62,CLOUDID:df87c1e5f11bbadaf7cc7de1cfb5b01f,BulkI
	D:nil,BulkQuantity:0,SF:102|850|865|898,TC:nil,Content:0|15|50|99,EDM:5,IP
	:nil,URL:99|1,File:nil,RT:nil,Bulk:nil,QS:nil,BEC:nil,COL:0,OSI:0,OSA:0,AV
	:0,LES:1,SPR:NO,DKR:0,DKP:0,BRR:0,BRE:0,ARC:0
X-CID-BVR: 2,SSN|SDN
X-CID-BAS: 2,SSN|SDN,0,_
X-CID-FACTOR: TF_CID_SPAM_SNR,TF_CID_SPAM_ULS
X-CID-RHF: D41D8CD98F00B204E9800998ECF8427E
X-UUID: 8c959396eef411f19a56ed5b684f684d-20261203
X-User: wangyibo@kylinos.cn
Received: from localhost.localdomain [(10.44.16.150)] by mailgw.kylinos.cn
	(envelope-from <wangyibo@kylinos.cn>)
	(Generic MTA with TLSv1.3 TLS_AES_256_GCM_SHA384 256/256)
	with ESMTP id 800055390; Thu, 03 Dec 2026 16:35:52 +0800
From: Wang Yibo <wangyibo@kylinos.cn>
To: Jens Axboe <axboe@kernel.dk>
Cc: Andrew Morton <akpm@linux-foundation.org>,
	Bart Van Assche <bvanassche@acm.org>,
	Ming Lei <ming.lei@redhat.com>,
	David Gow <david@davidgow.net>,
	Keith Teeple <keithrteeple@gmail.com>,
	thanhnguyentuan2007 <thanhnguyentuan2007@gmail.com>,
	linux-block@vger.kernel.org,
	linux-scsi@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH] lib/sbitmap: test that free() clears alloc_hint and ws
Date: Thu,  3 Dec 2026 16:35:49 +0800
Message-Id: <20261203083549.257985-1-wangyibo@kylinos.cn>
X-Mailer: git-send-email 2.25.1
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

Bart Van Assche's commit ddca9a368588 ("sbitmap: Clear alloc_hint and
ws pointers after freeing") made sbitmap_free() and sbitmap_queue_free()
clear the pointers they free, so that repeated teardown is safe.  Andrew
Morton asked for the sbitmap KUnit suite to be updated to cover this.

Extend the suite to check that sbitmap_free() clears alloc_hint and that
sbitmap_queue_free() clears ws, including a second free of each object
to pin down the idempotency that the scsi error-cleanup path relies on.

Link: https://lore.kernel.org/r/20261202112938.a596225d374bdf002bd1ad81@linux-foundation.org
Signed-off-by: Wang Yibo <wangyibo@kylinos.cn>
---
 lib/tests/sbitmap_kunit.c | 41 +++++++++++++++++++++++++++++++++++++++
 1 file changed, 41 insertions(+)

diff --git a/lib/tests/sbitmap_kunit.c b/lib/tests/sbitmap_kunit.c
index 284dcb5..935d143 100644
--- a/lib/tests/sbitmap_kunit.c
+++ b/lib/tests/sbitmap_kunit.c
@@ -45,6 +45,7 @@ static void sbitmap_test_init(struct kunit *test)
 	KUNIT_EXPECT_FALSE(test, sbitmap_any_bit_set(&sb));
 	KUNIT_EXPECT_EQ(test, sbitmap_weight(&sb), 0U);
 	sbitmap_free(&sb);
+	KUNIT_EXPECT_FALSE(test, sb.alloc_hint);
 
 	/* An explicitly requested shift is honoured. */
 	ret = sbitmap_init_node(&sb, depth, 3, GFP_KERNEL, NUMA_NO_NODE,
@@ -285,6 +286,44 @@ static void sbitmap_test_iterate_set(struct kunit *test)
 	sbitmap_free(&sb);
 }
 
+static void sbitmap_test_free_clears_alloc_hint(struct kunit *test)
+{
+	struct sbitmap sb;
+
+	KUNIT_ASSERT_EQ(test, sbitmap_init_node(&sb, BITS_PER_LONG, -1,
+						GFP_KERNEL, NUMA_NO_NODE,
+						false, true), 0);
+	KUNIT_EXPECT_TRUE(test, sb.alloc_hint);
+
+	sbitmap_free(&sb);
+
+	/*
+	 * alloc_hint is a __percpu pointer, so test it as a boolean, as in
+	 * sbitmap_test_init().  Clearing it makes repeated teardown safe,
+	 * which is what the scsi error-cleanup path relies on.
+	 */
+	KUNIT_EXPECT_FALSE(test, sb.alloc_hint);
+	sbitmap_free(&sb);
+	KUNIT_EXPECT_FALSE(test, sb.alloc_hint);
+}
+
+static void sbitmap_test_queue_free_clears_ws(struct kunit *test)
+{
+	struct sbitmap_queue sbq;
+
+	KUNIT_ASSERT_EQ(test, sbitmap_queue_init_node(&sbq, BITS_PER_LONG, -1,
+						      false, GFP_KERNEL,
+						      NUMA_NO_NODE), 0);
+	KUNIT_EXPECT_TRUE(test, sbq.ws);
+
+	sbitmap_queue_free(&sbq);
+
+	KUNIT_EXPECT_NULL(test, sbq.ws);
+	/* Repeated teardown must not pass a stale ws to kfree(). */
+	sbitmap_queue_free(&sbq);
+	KUNIT_EXPECT_NULL(test, sbq.ws);
+}
+
 static struct kunit_case sbitmap_test_cases[] = {
 	KUNIT_CASE(sbitmap_test_init),
 	KUNIT_CASE(sbitmap_test_calculate_shift),
@@ -294,6 +333,8 @@ static struct kunit_case sbitmap_test_cases[] = {
 	KUNIT_CASE(sbitmap_test_resize),
 	KUNIT_CASE(sbitmap_test_set_clear_bit),
 	KUNIT_CASE(sbitmap_test_iterate_set),
+	KUNIT_CASE(sbitmap_test_free_clears_alloc_hint),
+	KUNIT_CASE(sbitmap_test_queue_free_clears_ws),
 	{}
 };
 
-- 
2.25.1

