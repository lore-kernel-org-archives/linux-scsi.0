Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798174277;
	b=f2nGYHRP76yAsW335J0e7t/c0xDNvfh3+17B1EAqwybzxWS3KBYnRGiHQtWOuIzPX9uC
	 bWvQIxBeED4CdajraLbPHyFSRTXreY7kG/Zm7r8jw/RAlwoyK2G89SAEsXuyYoX0DhLhv
	 uZXptreOAgv80/FTR2TItpkloHoopin8r5RfykME5IT/G+UMpyxAecq5JaXUZmiTG8xPf
	 L8JWajyDU2TZMxMNQLNJyLFr+mgSiNU9VdIEYqUneOFujAXPsXozk6yAFX2ZY5yLcbKJp
	 fe5HMv+RWseF8xBYA/LsehmGfsBSVLxv6Jd+v7C15XexCvSrntkzgpe+pb4Bqfy+hCg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798174277;
	h=Received:DKIM-Signature:Received:From:Subject:Date:To:Cc:Message-Id:
	 X-Mailer:MIME-Version:Content-Type:X-Developer-Signature:
	 X-Developer-Key:X-Endpoint-Received:X-Original-From:Reply-To:
	 Content-Transfer-Encoding;
	bh=HyoQddlt4FHY7SRrlKwiFF8CwSh63+qbp7qKZtT+IRk=;
	b=BSvnECGDLzx+cE7U7q7JucqC4pnrfFXXDMKfBjXyLiy5HnpD1pSjwP9CzFFZ0zUfdE1s
	 kDajJ6cg71NtLYki2RMj4f+41/l6ZQ5+/zOKD2QguINvQ4LFbmIPcphfSRz1r0jXP7ccc
	 OSS32sS77wUJcqf67qx8Qm8nzRpYJA2HhRgfzAnf74hPduuhX7VTkS7UhO2xR5KqZJ3MQ
	 TdXKGtmuJRSz1h1uXcmC4M36Op/e18ruU6x5YMdEqmVSdoLuOQ3weJU36LSDzgzU7roGj
	 EzTb3ZxR6KCJHNmZDVPICSiLKsDi1wkfunBOYeotru3mKsDZRSE6OE6EG+yQd27pHOQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=GRcnKw7m;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1A351606A33D;
	Fri, 25 Dec 2026 04:51:16 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=GRcnKw7m
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1798174276;
	b=bViDvt7fzNfBxuo3nCD7Rte7zSnsUlgiYBoyBPKucXc1LO73/Ke+xeoR29JHQqyl4eCu
	 XfSbxhUquA1sAy7Wrp0WRMUbQSj7TmGc86xDk0EDjcqivczdURbykMw9/zb5PpUV+pf6v
	 K3mgbLE3fEpwPHWABA0u8ALGEeHMX/finXKFKZ2AFUkVf66v2oF5jmjMgIeGoj8nkcdIg
	 byGwfhFPpIAuaTbhUy9qpMgV/SwyFWPLXhqXyEMy3YvMY0gW35ujJiwEZy7P9LaD/IzN/
	 /ATJKUzVQAJLrmkG2a9pGA/X9t2+PBgPvUts0M++1vuH/dBjT5i41GMtaV8V1IFCOHA==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1798174276;
	h=DKIM-Signature:Received:From:Subject:Date:To:Cc:Message-Id:X-Mailer:
	 MIME-Version:Content-Type:X-Developer-Signature:X-Developer-Key:
	 X-Endpoint-Received:X-Original-From:Reply-To:
	 Content-Transfer-Encoding;
	bh=HyoQddlt4FHY7SRrlKwiFF8CwSh63+qbp7qKZtT+IRk=;
	b=RTiSATvB+Nutzgx8zDNuDdYiKzJy52vqVZjw+KNXutfCFkHwqp6vvG7XZV/Cq/5q+KYC
	 6DvpXaaSLD2uTe8Mw+ZWwBFBIx7s7P0PBw9y2ux9vi0sXL2sZGu0+smDy1bA1TKED9d4+
	 gc0pYhb3FtojGalMibbU0RmfAOGd7OlN1uj0ruCSMNLIDaCmiqJkaiMZCOhu8H5MiQ5Kb
	 M0Dwis/nwy9uhaz0d5zoKVXGDjMwfrbsOcSTGyMLLglGXAMkpa4rGh6eVQoO1YuNsJPmo
	 abMK2D5jmslvZWz7KgeelRRYwXiQYfElYVI9es4YXEOL/Xp4eS6mr3xHnBvPsSV8LNA==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 5AD431F000D9;
	Fri, 25 Dec 2026 04:51:16 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798174276;
	bh=HyoQddlt4FHY7SRrlKwiFF8CwSh63+qbp7qKZtT+IRk=;
	h=From:Subject:Date:To:Cc:Reply-To;
	b=GRcnKw7mD8nmGCWo5q9FuBNgFAteKc716SJR5rSnZneKHeAfp7VOSBRYAHWj6f5wI
	 D8xv884mE6E8lr/bH2OTbqVd9u4ktr4HnELY76VtKw3UFLxO4kiIaDu7p5vlkCHl8g
	 yKMLzxHxZX+k5R2SBMRIEpqcKm3FsJ75j95lWYPQUhYDEiyQGENMoMTDPbYwgEX0ZP
	 juofsMhItlbNHjAApMv/p7KselEulYYY7mP2AGVSBGY9UJYjNJnj+atO7pg3r39jKI
	 lS9qa9CjKldfgBZHVjX1e+IMheolukAQmoLERWev8QRv7Spl2wBZ3/ZlWJXHrLqbmB
	 cYcnjeqCBazXw==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id A76345782B;
	Fri, 25 Dec 2026 04:51:15 +0000 (UTC)
From: Bin Luo via B4 Relay <devnull+luob87709.gmail.com@kernel.org>
Subject: [PATCH] scsi: target: iscsi: Read sk_user_data and orig_data_ready
 under sk_callback_lock
Date: Fri, 25 Dec 2026 12:51:14 +0800
To: "Martin K. Petersen" <mkp@kernel.org>
Cc: Mike Christie <michael.christie@oracle.com>, 
 Dmitry Bogdanov <d.bogdanov@yadro.com>, target-devel@vger.kernel.org, 
 linux-scsi@vger.kernel.org, stable@vger.kernel.org
Message-Id: <20261225045114.375-1-luob87709@gmail.com>
X-Mailer: b4 0.16.0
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798174274; l=2621;
 i=luob87709@gmail.com; h=from:subject:message-id;
 bh=tUEq5kyIDURXg7FWGan8WE8fNPuXO1ExV3P62GM0vfE=;
 b=WBOW/SF6QsubXW3FaWh0KjlPumymKHGvSUZ1nwmbE5MAU8vQ8p8H8wpeVS7P0I9BWChMCh1GI
 PacIyxmKL27BrulWhqrvvGXidvawz2i93rcqSXZtdpXq2R/7RSil0dM
X-Developer-Key: i=luob87709@gmail.com; a=ed25519;
 pk=qac/JyfPpjPD91IsbcZY5AvHG2LdM5meIPeVzh4kuN0=
X-Endpoint-Received: by B4 Relay for luob87709@gmail.com/default with
 auth_id=1739
X-Original-From: Bin Luo <luob87709@gmail.com>
Reply-To: luob87709@gmail.com
Content-Transfer-Encoding: 7bit

From: Bin Luo <luob87709@gmail.com>

iscsi_target_sk_data_ready() has two lock-ordering bugs against concurrent
socket callback setup and teardown:

First, it reads conn = sk->sk_user_data before acquiring sk_callback_lock,
then checks sk->sk_user_data instead of conn under the lock. If
iscsi_target_set_sock_callbacks() installs sk->sk_user_data concurrently,
conn can remain NULL and be dereferenced when testing conn->login_flags.

Second, when LOGIN_FLAGS_READ_ACTIVE is already set, it releases
sk_callback_lock before reading and invoking conn->orig_data_ready. Once
the lock is dropped, iscsi_target_do_login_rx() on its error path can
restore the socket callbacks, clear sk->sk_user_data, and free conn,
leaving iscsi_target_sk_data_ready() to dereference a freed iscsit_conn.

Match iscsi_target_sk_state_change() by reading sk->sk_user_data and
caching conn->orig_data_ready while holding sk_callback_lock, then calling
the cached callback after releasing the lock.

Fixes: d381a8010a05 ("iscsi-target: Add login negotiation multi-plexing support")
Fixes: 1c130ae00b76 ("iscsi-target: make sure to wake up sleeping login worker")
Cc: stable@vger.kernel.org
Signed-off-by: Bin Luo <luob87709@gmail.com>
---
 drivers/target/iscsi/iscsi_target_nego.c | 12 ++++++++----
 1 file changed, 8 insertions(+), 4 deletions(-)

--- a/drivers/target/iscsi/iscsi_target_nego.c
+++ b/drivers/target/iscsi/iscsi_target_nego.c
@@ -382,17 +382,21 @@
 
 static void iscsi_target_sk_data_ready(struct sock *sk)
 {
-	struct iscsit_conn *conn = sk->sk_user_data;
+	struct iscsit_conn *conn;
+	void (*orig_data_ready)(struct sock *sk);
 	bool rc;
 
 	trace_sk_data_ready(sk);
-	pr_debug("Entering iscsi_target_sk_data_ready: conn: %p\n", conn);
 
 	write_lock_bh(&sk->sk_callback_lock);
-	if (!sk->sk_user_data) {
+	conn = sk->sk_user_data;
+	if (!conn) {
 		write_unlock_bh(&sk->sk_callback_lock);
 		return;
 	}
+	pr_debug("Entering iscsi_target_sk_data_ready: conn: %p\n", conn);
+	orig_data_ready = conn->orig_data_ready;
+
 	if (!test_bit(LOGIN_FLAGS_READY, &conn->login_flags)) {
 		write_unlock_bh(&sk->sk_callback_lock);
 		pr_debug("Got LOGIN_FLAGS_READY=0, conn: %p >>>>\n", conn);
@@ -406,9 +410,9 @@
 	if (test_and_set_bit(LOGIN_FLAGS_READ_ACTIVE, &conn->login_flags)) {
 		write_unlock_bh(&sk->sk_callback_lock);
 		pr_debug("Got LOGIN_FLAGS_READ_ACTIVE=1, conn: %p >>>>\n", conn);
-		if (iscsi_target_sk_data_ready == conn->orig_data_ready)
+		if (iscsi_target_sk_data_ready == orig_data_ready)
 			return;
-		conn->orig_data_ready(sk);
+		orig_data_ready(sk);
 		return;
 	}
 
-- 
2.43.0


