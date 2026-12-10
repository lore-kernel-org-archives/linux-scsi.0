Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=124.126.103.232
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796893532;
	b=KDVWCekhmactoraMC0Y9hRKoAaHu4KHQHGJvGa9go5ec9Bm8qfUN5v1fDCYZ8/+V8ODJ
	 YLYDnR/YrMzjFzDiVAzAXCk5+xT8u5UZG9HP0eck6pDW22VOrz3SlWdNbxqk/OBFTtgY+
	 SRy8xshuro1ddIPp2GipDTymAVQ89kQW/swin+VfCABfQhu6q4Zu4nxTQe2qm/sxGRsBC
	 kBDExVU9F9dfvhHsbDyiGuL5/tU3CfJ2fnOMFxf2ZtRbVWzw1JshoocXgOCCz/Ai9Xn+U
	 fkSEWUJLkIh/NjlmeFW8wYnbjJlrbe6G0TCGdxWzfi47mOlfSImGKAEFpSBN3nMjmeg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796893532;
	h=DMARC-Filter:X-UUID:X-CID-CACHE:X-CID-P-RULE:X-CID-O-INFO:X-CID-META:
	 X-CID-BVR:X-CID-BAS:X-CID-FACTOR:X-CID-RHF:X-UUID:X-User:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=3UNIU7PmwwklAlM4dGL5dpprVgVEoCVCwFnuqIm3A70=;
	b=D8H2QS0hkNUxAnpT58xd/7gBRTwGY1JJxn+Zox+EJ7aPJO+FxLuy2X8FzW1CEENGQtQU
	 BrpPeHgNhBIWtrC9GzVCzOcOeKVjP+uce1jIkfv+31AzsZteY5PsnNbbOLd98+257eKfL
	 /ogSMWkdSr36wMEoy67UITveJ7EfrfepoiwGrTE5u6nD4/zb+L6wumokG7Oci9CFkYSUg
	 Hc2GGDFB3Jvqoxme7h1hXTsCIfsmK5MMPfkkYRa+Zt9T3QJ/jF+MAhCR7s6VtCdlFe1Qj
	 sOAOWImmvsmjs6V0mHNYlNVcMKaMAflf29GmlroITbE4jW22g8sgZRPq/ymFsu51wVQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=kylinos.cn;
	spf=pass smtp.mailfrom=kylinos.cn;
	arc=none smtp.remote-ip=124.126.103.232
Received: from mailgw.kylinos.cn (mailgw.kylinos.cn [124.126.103.232])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4788A606A31D;
	Thu, 10 Dec 2026 09:05:30 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4788A606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=kylinos.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=kylinos.cn
X-UUID: d6eed982f47811f19a56ed5b684f684d-20261210
X-CID-CACHE: Type:Local,Time:202612101705+08,HitQuantity:1
X-CID-P-RULE: Release_Ham
X-CID-O-INFO: VERSION:1.3.19,REQID:3de1d798-264f-48b4-9ec9-81b6aa955167,IP:0,U
	RL:0,TC:0,Content:-25,EDM:25,RT:0,SF:0,FILE:0,BULK:0,RULE:Release_Ham,ACTI
	ON:release,TS:0
X-CID-META: VersionHash:7db8b62,CLOUDID:3baa9ca942014b254d7d79a3570e2b83,BulkI
	D:nil,BulkQuantity:0,SF:81|82|102|850|865|898,TC:nil,Content:0|15|50|99,ED
	M:5,IP:nil,URL:99|1,File:nil,RT:nil,Bulk:nil,QS:nil,BEC:nil,COL:0,OSI:0,OS
	A:0,AV:0,LES:1,SPR:NO,DKR:0,DKP:0,BRR:0,BRE:0,ARC:0
X-CID-BVR: 2,SSN|SDN
X-CID-BAS: 2,SSN|SDN,0,_
X-CID-FACTOR: TF_CID_SPAM_SNR,TF_CID_SPAM_ULS
X-CID-RHF: D41D8CD98F00B204E9800998ECF8427E
X-UUID: d6eed982f47811f19a56ed5b684f684d-20261210
X-User: wangyibo@kylinos.cn
Received: from localhost.localdomain [(10.44.16.150)] by mailgw.kylinos.cn
	(envelope-from <wangyibo@kylinos.cn>)
	(Generic MTA with TLSv1.3 TLS_AES_256_GCM_SHA384 256/256)
	with ESMTP id 1293184694; Thu, 10 Dec 2026 17:05:26 +0800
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
Subject: [PATCH v4] lib/sbitmap: test that free() clears alloc_hint and ws
Date: Thu, 10 Dec 2026 17:05:23 +0800
Message-Id: <20261210090523.241907-1-wangyibo@kylinos.cn>
X-Mailer: git-send-email 2.25.1
In-Reply-To: <20261207010704.283431-1-wangyibo@kylinos.cn>
References: <20261207010704.283431-1-wangyibo@kylinos.cn>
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

sbitmap_free() and sbitmap_queue_free() clear the pointers they free,
making repeated teardown safe.  Andrew Morton asked for the sbitmap
KUnit suite to be updated to cover this.

Extend the suite to check that sbitmap_free() clears alloc_hint and that
sbitmap_queue_free() clears ws, including a second free of each object.
Also check the embedded sbitmap that sbitmap_free() is called on from
sbitmap_queue_free(), and add a zero-depth case that poisons the struct
before initialization to verify map and alloc_hint are cleared.

Use KUNIT_ASSERT_*() before each second free so that a regression stops
the test instead of passing a stale pointer to free_percpu(), kfree() or
kvfree().

Link: https://lore.kernel.org/r/20261202112938.a596225d374bdf002bd1ad81@linux-foundation.org
Signed-off-by: Wang Yibo <wangyibo@kylinos.cn>
---
v4:
- Describe the SCSI error path accurately: it frees once and relies on
  sbitmap_init_node() clearing alloc_hint on its failure path.
- Remove the dependency note with its bare commit hash from the commit
  message; state that the assertions guard against double-free instead.
- Add a changelog below the --- line.
- Check sb.map, sbq.sb.alloc_hint and sbq.sb.map around the second free.
- Use KUNIT_EXPECT_NOT_NULL() for sbq.ws, which is a normal pointer.
- Add a zero-depth test that poisons the struct before initialization.
v3:
- Remove the hardcoded commit hash from the code comment.
v2:
- Use KUNIT_ASSERT_*() before the second free of each object.
---
 lib/tests/sbitmap_kunit.c | 75 +++++++++++++++++++++++++++++++++++++++
 1 file changed, 75 insertions(+)

diff --git a/lib/tests/sbitmap_kunit.c b/lib/tests/sbitmap_kunit.c
index 284dcb5..e12cf00 100644
--- a/lib/tests/sbitmap_kunit.c
+++ b/lib/tests/sbitmap_kunit.c
@@ -12,6 +12,7 @@
 #include <linux/bitmap.h>
 #include <linux/gfp.h>
 #include <linux/sbitmap.h>
+#include <linux/string.h>
 
 #include <kunit/test.h>
 
@@ -45,6 +46,7 @@ static void sbitmap_test_init(struct kunit *test)
 	KUNIT_EXPECT_FALSE(test, sbitmap_any_bit_set(&sb));
 	KUNIT_EXPECT_EQ(test, sbitmap_weight(&sb), 0U);
 	sbitmap_free(&sb);
+	KUNIT_EXPECT_FALSE(test, sb.alloc_hint);
 
 	/* An explicitly requested shift is honoured. */
 	ret = sbitmap_init_node(&sb, depth, 3, GFP_KERNEL, NUMA_NO_NODE,
@@ -68,6 +70,24 @@ static void sbitmap_test_init(struct kunit *test)
 	KUNIT_EXPECT_EQ(test, ret, -EINVAL);
 }
 
+/*
+ * A zero depth takes an early return in sbitmap_init_node().  Poison the
+ * struct first so that leftover pointers are caught: both map and
+ * alloc_hint must be cleared before the return makes a later free safe.
+ */
+static void sbitmap_test_init_zero_depth(struct kunit *test)
+{
+	struct sbitmap sb;
+
+	memset(&sb, 0x5a, sizeof(sb));
+	KUNIT_ASSERT_EQ(test, sbitmap_init_node(&sb, 0, -1, GFP_KERNEL,
+						NUMA_NO_NODE, false, true), 0);
+	KUNIT_ASSERT_NULL(test, sb.map);
+	/* alloc_hint is __percpu: test it as a boolean, as above. */
+	KUNIT_ASSERT_FALSE(test, sb.alloc_hint);
+	sbitmap_free(&sb);
+}
+
 static void sbitmap_test_calculate_shift(struct kunit *test)
 {
 	/* Maps too small to spread over several words keep the default. */
@@ -285,8 +305,61 @@ static void sbitmap_test_iterate_set(struct kunit *test)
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
+	KUNIT_EXPECT_NOT_NULL(test, sb.map);
+
+	sbitmap_free(&sb);
+
+	/*
+	 * alloc_hint is a __percpu pointer, so test it as a boolean, as in
+	 * sbitmap_test_init().  Use ASSERT before freeing again so that a
+	 * failure stops the test instead of passing a stale pointer to
+	 * free_percpu() or kvfree().
+	 */
+	KUNIT_ASSERT_FALSE(test, sb.alloc_hint);
+	KUNIT_ASSERT_NULL(test, sb.map);
+	sbitmap_free(&sb);
+	KUNIT_EXPECT_FALSE(test, sb.alloc_hint);
+	KUNIT_EXPECT_NULL(test, sb.map);
+}
+
+static void sbitmap_test_queue_free_clears_ws(struct kunit *test)
+{
+	struct sbitmap_queue sbq;
+
+	KUNIT_ASSERT_EQ(test, sbitmap_queue_init_node(&sbq, BITS_PER_LONG, -1,
+						      false, GFP_KERNEL,
+						      NUMA_NO_NODE), 0);
+	KUNIT_EXPECT_NOT_NULL(test, sbq.ws);
+	KUNIT_EXPECT_TRUE(test, sbq.sb.alloc_hint);
+	KUNIT_EXPECT_NOT_NULL(test, sbq.sb.map);
+
+	sbitmap_queue_free(&sbq);
+
+	/*
+	 * sbitmap_queue_free() also calls sbitmap_free() on the embedded
+	 * sbitmap.  Assert before freeing again so no stale pointer reaches
+	 * kfree(), free_percpu() or kvfree().
+	 */
+	KUNIT_ASSERT_NULL(test, sbq.ws);
+	KUNIT_ASSERT_FALSE(test, sbq.sb.alloc_hint);
+	KUNIT_ASSERT_NULL(test, sbq.sb.map);
+	sbitmap_queue_free(&sbq);
+	KUNIT_EXPECT_NULL(test, sbq.ws);
+	KUNIT_EXPECT_FALSE(test, sbq.sb.alloc_hint);
+	KUNIT_EXPECT_NULL(test, sbq.sb.map);
+}
+
 static struct kunit_case sbitmap_test_cases[] = {
 	KUNIT_CASE(sbitmap_test_init),
+	KUNIT_CASE(sbitmap_test_init_zero_depth),
 	KUNIT_CASE(sbitmap_test_calculate_shift),
 	KUNIT_CASE(sbitmap_test_get_exhaust),
 	KUNIT_CASE(sbitmap_test_put_reuse),
@@ -294,6 +367,8 @@ static struct kunit_case sbitmap_test_cases[] = {
 	KUNIT_CASE(sbitmap_test_resize),
 	KUNIT_CASE(sbitmap_test_set_clear_bit),
 	KUNIT_CASE(sbitmap_test_iterate_set),
+	KUNIT_CASE(sbitmap_test_free_clears_alloc_hint),
+	KUNIT_CASE(sbitmap_test_queue_free_clears_ws),
 	{}
 };
 
-- 
2.25.1

