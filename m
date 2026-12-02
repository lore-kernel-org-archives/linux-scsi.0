Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796181996;
	b=BB72M2Ne6HjJA3dP5Soh9e7ZHR73VQnR5Q9S/LzEBzbn7smxw24lKFvU/7Nr92JKH2i+
	 PYpRYdlcnJUN1i/BbpvHBF70uDTqT2qzoWvvGgOfEooH6GXHETcSHNUN1RNVgMgP3s4W7
	 uRxaiM4W8MwvLQ3rr9JEaDBOZ+lp4xzFkkoco1006to2G6vGDiLY9uAcOzt9aNt9pwjsv
	 oF1ljihyVJQyFNXK3Pz9uzW2+m4PKls9eFOJEzgL966NzusD6MNk+2zp/bP4f4sOw8mCT
	 W5ZsqP8MKoEY4VpVykskN5Pj/H17ylr4d1dc2ZYK3uj9yzkGDEHlwneui07/8Ualv9g==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796181996;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=MF3v6CfBKdQJyEHs97hqpVv8d7IPBybbZrUNuvOSh6s=;
	b=GuSndpwtKszJ+GJIjXyV6Ge0vddBG+kfmEP70oERbITVDDJNGsf7GCKpr/1mQgQSJOms
	 SLbJdB2zO61k60+qqC7mv6Ax5RlsYohYvKk4O8upheYreQS3+EtaOG/sJYSCNnAXChNLb
	 0Od7QUPvZh7Kwakdv6JTh1rxO7v8dzXfZ03K19yRACigrsY+FkUSc3gdW+9D1Yw5sDW72
	 6u+0HcgPB9yrmL04c5TfSq3c2Tuxo3Uapja8pRMTGTKp9JNG4Vj1B57eBxJRCdWQFofUf
	 RV5/vvUDMP5umMqQbUGjBgBSkvczsN+b01IVXVyO06qg6KuCdHbos76n3aQscOZ48zA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=O18NozGE;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3A428606A322;
	Wed,  2 Dec 2026 03:26:36 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=O18NozGE
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796181996;
	b=Ci+5SdP4vH1D94TzA4VUkhkJ0UJ1+RmPVku90+IsGuVqE27dVrTv9R6pg/l33hxWe9C9
	 Ele+JihsfqGuDj947pWAkkDoZdFb9d0n4/LI/FH7imJPzCZbtkoj2OyQGImaY+eJCbVPy
	 RoozbefGgNXS45yQEQS1Y0ZkQ7pV2/jeTg7+yksVgUepgrkvCybJIDIt6XG916hu4LRxf
	 eQk3RBff3dNWiPsslLsGNEowx53IzbXIiQDtslIClpBlta3nYNuYtuTaShZZq8qmf4Gms
	 qpJR6JvcixAYKZ8aDp2GseBABSQ2qmF4scu1E9gAunr7net0SNHZ4JM2AK4elIxjw8Q==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796181996;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=MF3v6CfBKdQJyEHs97hqpVv8d7IPBybbZrUNuvOSh6s=;
	b=CU8w6gMnLj51W9wXVkNKYpsl1j5jHrv74Frq8GLZZp4E/MPaYrEASz7d9dsKnKCyUh9U
	 EPcmQbVE6ccZQ58pxYczfqjEYHMOaDE9EX6PXql/wxMlmCNIChS1Mml+iUHH3/nB/c/MC
	 sFmRTIQS01F91z8VvseN9tpQZE0IMU1VmPcq+LGUkq7PzLUMLeGQwlRYAe4HqJyIrSp+Z
	 jRlhjv41lS30+/WTh0zxxqZD5jonfi4iNydSW/WjpqmiK2FogYETcIywn0fQ6aseeVcIS
	 h6YUfrES6SlB5Nr4nweEjC/tTqDfJryyTqCtY4Q45xbdXLBA1E9a2c0qG3CfpEeJ8Yw==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 3E89A1F008A0;
	Wed,  2 Dec 2026 03:26:35 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796181996;
	bh=MF3v6CfBKdQJyEHs97hqpVv8d7IPBybbZrUNuvOSh6s=;
	h=From:Date:Subject:To:Cc:Reply-To;
	b=O18NozGEKFYGg6TcoGS3NR44dlapQ6UO/Q6x9y75tXfI5HtpmZD/TD90riGta1V8c
	 UBVq7808P13GzoHJ9E6DLAYtgob3gkaOWieppItDXlr84UiIZjVBMSFNoqFwm5o9/L
	 2ENv7kvgwtU3TFi6SCSG7AwGhGeiDYc0BRAAX3eFJ1m6/QduAcaHRD4t+snW9wwQ/o
	 w0AchLKbk9XUc9SmDt2XnefhIa03Bb1C8Skrz4vMhyTasxa076TW7rTlpmaKro/jUe
	 QuvL8zHFIZwm559+rsjAJijGYq+9E7PkicN8QBSnzzU+rAmgUEmv8qmsdhTFAt4Yc3
	 np7OCt4haV0lg==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id ACBE14F1FA;
	Wed,  2 Dec 2026 03:26:34 +0000 (UTC)
From: Zijie Zhao via B4 Relay <devnull+zzjas98.gmail.com@kernel.org>
Date: Tue, 01 Dec 2026 21:26:35 -0600
Subject: [PATCH] scsi: qla2xxx: Fix heap overflow in
 qla2x00_get_tgt_stats()
X-Mailing-List: linux-scsi@vger.kernel.org
List-Id: <linux-scsi.vger.kernel.org>
List-Post: <mailto:linux-scsi@vger.kernel.org>
List-Help: <mailto:linux-scsi+help@vger.kernel.org>
List-Subscribe: <mailto:linux-scsi+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-scsi+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-scsi+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Message-Id: <20261201-kbug-l941-v1-1-f18d98e4ca0b@gmail.com>
X-B4-Tracking: v=1; b=H4sIAOqPD2sC/yXM3wpAMBSA8VfRubbaWfLvVeRim4OD0IaUvLvh8
 ldf3wWeHJOHMrrA0cGelzkA4whsr+eOBDfBoKRKUUkUo9k7MRUJikRnaWFkIzG3EPrVUcvn96r
 q3343A9ntHcB9P/Z8Yq1tAAAA
X-Change-ID: 20261201-kbug-l941-4a769b0d018c
To: Nilesh Javali <njavali@marvell.com>, 
 GR-QLogic-Storage-Upstream@marvell.com, 
 "Martin K. Petersen" <mkp@kernel.org>
Cc: "James E.J. Bottomley" <James.Bottomley@HansenPartnership.com>, 
 Saurav Kashyap <skashyap@marvell.com>, 
 Himanshu Madhani <himanshu.madhani@oracle.com>, linux-scsi@vger.kernel.org, 
 linux-kernel@vger.kernel.org, stable@vger.kernel.org, 
 Zijie Zhao <zzjas98@gmail.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796181994; l=1862;
 i=zzjas98@gmail.com; s=20261126; h=from:subject:message-id;
 bh=WRmWixsqw/rt5yQfzoRFN9QHXc6cag8pj60vfnZ49nU=;
 b=PEBxtOjFsRZQPZkEK3nPjg60zqDnjoEOtXkmbX6XL+/29Xdkxkl62k8JNiiREuLIWSJ0TZUAo
 GCDl1q8Jf36CjkjZVymo1OD5ALOXIpNRVcROeIC/ZRlU5cNp0FzcaDF
X-Developer-Key: i=zzjas98@gmail.com; a=ed25519;
 pk=JH1SXIjc6vLfCjl6NzH9q8FTNJnOj4FyHWYhz1uELOE=
X-Endpoint-Received: by B4 Relay for zzjas98@gmail.com/20261126 with
 auth_id=1645
X-Original-From: Zijie Zhao <zzjas98@gmail.com>
Reply-To: zzjas98@gmail.com
Content-Transfer-Encoding: 7bit

From: Zijie Zhao <zzjas98@gmail.com>

qla2x00_get_tgt_stats() requires a 16-byte request payload
(sizeof(struct ql_vnd_stat_entry)) but copies it into an 8-byte
struct ql_vnd_tgt_stats_param. Every accepted QL_VND_GET_TGT_STATS
request therefore writes 8 bytes of caller data past the end of the
allocation, which can corrupt adjacent slab memory.

The handler only uses tgt_id and stat_type, so copy just
sizeof(*req_data) bytes. Keep the length check so that the 16-byte
requests user space sends today are still accepted.

Found by a static analysis tool.

The fix and this changelog were drafted with AI assistance (Claude Code,
with a second review by OpenAI Codex), then reviewed by the submitter.

Fixes: dbf1f53cfd23 ("scsi: qla2xxx: Implementation to get and manage host, target stats and initiator port")
Cc: stable@vger.kernel.org
Signed-off-by: Zijie Zhao <zzjas98@gmail.com>
---
Testing:
- Compile-tested on x86_64 (allmodconfig, W=1):
  drivers/scsi/qla2xxx/qla_bsg.o; no new warnings.
- checkpatch.pl --strict: no errors or warnings.
---
 drivers/scsi/qla2xxx/qla_bsg.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/drivers/scsi/qla2xxx/qla_bsg.c b/drivers/scsi/qla2xxx/qla_bsg.c
index ab559048dbb8..65dbe71ff309 100644
--- a/drivers/scsi/qla2xxx/qla_bsg.c
+++ b/drivers/scsi/qla2xxx/qla_bsg.c
@@ -3258,7 +3258,7 @@ qla2x00_get_tgt_stats(struct bsg_job *bsg_job)
 	/* Copy the request buffer in req_data */
 	sg_copy_to_buffer(bsg_job->request_payload.sg_list,
 			  bsg_job->request_payload.sg_cnt,
-			  req_data, req_data_len);
+			  req_data, sizeof(*req_data));
 
 	response_len = sizeof(struct ql_vnd_tgt_stats_resp) +
 		sizeof(struct ql_vnd_stat_entry);

---
base-commit: 4be084ac36f95f95e21a1e39207e87326967a73d
change-id: 20261201-kbug-l941-4a769b0d018c

Best regards,
--  
Zijie Zhao <zzjas98@gmail.com>


