Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798365600;
	b=p6sk+t+YTkgb6gZRi9tQz6HIvEJJ7+Vizg3U1xT0Smu7heSiyVfsQFyqpknFW/9SeSxA
	 ceJge74TkWkZencvHoPj3BVX6Fpjsd+zBBtcebv4PTpI/jTDOBHpGlPBX6uNfvziBnRtY
	 QWo5dE1jAlSrNG6CIYNPQcEvnUG7tijbSaH6Gl9oj1842zwzLznwZe+Cb0P6pLWjGwYyW
	 1/RiwUJpBBh/UUvJzP4qS6nqHKj7VHuwlevLxS8FoksDQQBbApWm33b/h7tOFeF4QevIy
	 aVryd+bAvwLoFbccTSw1QTLAPnjCAru0puO6W7VscQK5MZUqu0MUqkpMl4CUT0I20gA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798365600;
	h=Received:DKIM-Signature:Received:From:Date:Subject:To:Cc:Message-ID:
	 X-Mailer:MIME-Version:Content-Type:X-Developer-Signature:
	 X-Developer-Key:X-Endpoint-Received:X-Original-From:Reply-To:
	 Content-Transfer-Encoding;
	bh=eRIvvjEkOnnCwwclBnGHZXlqx9KZe7OWUvuGXYb4E+s=;
	b=ePSA1dXnZrIeS21Dld1x059oU6khpXHFJIcDUO2a0SmAmls0KeZSq9VVRfyTsL59g8D2
	 bSuGFGHAZZYWQPRPUTKHBs18s63OHI+UQTO37Uy3BKjV/QtZPWxpUlsSk/rvHzv2iEn5c
	 qTqLKd0UeFB4aimdrynOKxmy8WIX/iL+TwRtvtpHJhp0KrG+zTKmxqv5algGEpkzVdVeF
	 Ep4NeuxQ/GmiykVAoZ6UHeQzE6UfCIR0M3Fk+tuBDMYUwltkQ85tWvOnsXZTDLV3L6KwS
	 dLkLNM+BGsYqsV4Iu+mJaaawMwWVIfsoWrVmqrRZr6kiWBydrz7D+lmuPbat/AGFq3A==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=TZlwXPvA;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2593F606A31A;
	Sun, 27 Dec 2026 09:59:59 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=TZlwXPvA
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1798365599;
	b=l8hTKx/unAV6sJ7CPAYcmaZDB4Xf6R13g5G4CIFmJgVLzKK1J41JageyVWWwVPkdPODz
	 LJy+yrSyo9jzb7/t1xA1gPaUFq3vAba2nHiwYhnJbWBkMPaRN0y6xqL93t1lLV+RYt88H
	 CmtHemGY1Vr8GxafyhdSAz5NvRXPqn7/Bje024PsLidMsGkoYf5KHPmwchc/if7cXQzzd
	 RGSJ45w6DrxG3WXCEnE4mefRVJ1W/xSELzjrA2pLtRZmUPinXSGVkpLVowNf/Pe5GXva/
	 B3KBYy1G/2pDKaODqLUdrav+axVecqRE9slQ/xon6uwuvT1cyOVjvtZUM8mjnNFN/Ug==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1798365599;
	h=DKIM-Signature:Received:From:Date:Subject:To:Cc:Message-ID:X-Mailer:
	 MIME-Version:Content-Type:X-Developer-Signature:X-Developer-Key:
	 X-Endpoint-Received:X-Original-From:Reply-To:
	 Content-Transfer-Encoding;
	bh=eRIvvjEkOnnCwwclBnGHZXlqx9KZe7OWUvuGXYb4E+s=;
	b=xJD+EncUFZgB1j9t2MEZ5Cc2XlIVpBxzp3YZ9Do3X11PoqIO6L2Z6aYdJM7wykH1eJdO
	 Mc20Oj9e38BoAQm9D8xpb0AOszex3pyK84Enctde54K0UxueGMOBsJPoxmSu52ABWlCvT
	 RAZoJi83rUB8rhMXrAIZeY6/g2/N1XHjNhCsROsKRvsERuCmMa5iqgbmgjt80ID7oywns
	 wZXyZw7q86jUsht7ezgXpkjSZ1Fnz+veFsUzkIXJ/tgThYDKMHhwoWmXOL8YilwogQjk4
	 lfb/yyuSGMrtACfae+PThoDlB2yTJCGXJnSa9FZzhq5NIdJgtkthfKORAf0vQRJAqMg==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 50A651F000D9;
	Sun, 27 Dec 2026 09:59:59 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798365599;
	bh=eRIvvjEkOnnCwwclBnGHZXlqx9KZe7OWUvuGXYb4E+s=;
	h=From:Date:Subject:To:Cc:Reply-To;
	b=TZlwXPvAobwPj80wJ0flHYrIzTaLT6xKtmRzSnMoImhMzuUBX95ozm9UToPfgXmN+
	 HLLjncZRykb/Z3rnbZaTfi8lqCueH3OC2afh/mMQBPUwSZA3hyKNgYeOtJYdWxaRXa
	 3J2DHJmDjVm6qExQRhNGfsZvIOTkn7xVOS8wg2gG5SPr7eXqxtM/KBdgxIvsOQSoCZ
	 cLthAAlvVI0MyfMelwDLLzbcLgGVL7qPp0LW6jy5L3+abf8k8K7IVeico0Mlwz7yaB
	 HYm/gPU7bIvTXGRuvno5blu134ong6k6eiwDgpXJnUO78Jwop5t6hOgJIGpAL3ifqd
	 FAb0WHsj61/Vw==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id A6E9758030;
	Sun, 27 Dec 2026 09:59:58 +0000 (UTC)
From: Bin Luo via B4 Relay <devnull+luob87709.gmail.com@kernel.org>
Date: Sun, 27 Dec 2026 17:55:26 +0800
Subject: [PATCH] scsi: iscsi_tcp: queue xmit under sk_callback_lock in
 iscsi_sw_tcp_write_space()
To: Lee Duncan <lduncan@suse.com>, Chris Leech <cleech@redhat.com>, 
 Mike Christie <michael.christie@oracle.com>, 
 "James E.J. Bottomley" <James.Bottomley@HansenPartnership.com>, 
 "Martin K. Petersen" <mkp@kernel.org>
Cc: open-iscsi@googlegroups.com, linux-scsi@vger.kernel.org, 
 linux-kernel@vger.kernel.org, stable@vger.kernel.org
Message-ID: <179836559395.358.4098647682471268884.iscsi-tcp-write-space-uaf-v1@b4>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798365593; l=1807;
 i=luob87709@gmail.com; h=from:subject:message-id;
 bh=B98UQQOOAPcTTuXe5dpIPQWHziKKVYCw8ILd7gwG7fw=;
 b=63kAP7Rf50Sghwv+Ywb7Pn0eBRDXi6DR0S8JhewEMixacUMRgVA4MSirgcP/JqJjMFKuy3GG7
 +S8nW4Jmt3OCFr49HZXmtvHa8TiSwjeeIcivlXDh20ZRaU6I1WETsVh
X-Developer-Key: i=luob87709@gmail.com; a=ed25519;
 pk=qac/JyfPpjPD91IsbcZY5AvHG2LdM5meIPeVzh4kuN0=
X-Endpoint-Received: by B4 Relay for luob87709@gmail.com/default with
 auth_id=1739
X-Original-From: Bin Luo <luob87709@gmail.com>
Reply-To: luob87709@gmail.com
Content-Transfer-Encoding: 7bit

From: Bin Luo <luob87709@gmail.com>

iscsi_sw_tcp_write_space() drops sk_callback_lock before calling
old_write_space(), and then dereferences conn in ISCSI_SW_TCP_DBG()
and iscsi_conn_queue_xmit() without holding sk_callback_lock or a
reference on conn.

Because iscsi_sw_tcp_release_conn() relies on
iscsi_sw_tcp_conn_restore_callbacks() taking
write_lock_bh(&sk->sk_callback_lock) to synchronize against socket
callbacks before iscsi_conn_teardown() flushes conn->xmitwork and
frees conn, a concurrent teardown (for example when
setsockopt(SO_SNDBUF) invokes sk_write_space() after
kernel_sock_shutdown() has released lock_sock()) can free conn while
iscsi_sw_tcp_write_space() still accesses it and re-queues
conn->xmitwork.

Move ISCSI_SW_TCP_DBG() and iscsi_conn_queue_xmit() under
sk_callback_lock, matching iscsi_sw_tcp_data_ready() and
iscsi_sw_tcp_state_change(), and call old_write_space() after
unlocking.

Fixes: 03adb5f91280 ("[SCSI] iscsi_tcp: fix locking around iscsi sk user data")
Cc: stable@vger.kernel.org
Signed-off-by: Bin Luo <luob87709@gmail.com>
---
 drivers/scsi/iscsi_tcp.c | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/drivers/scsi/iscsi_tcp.c b/drivers/scsi/iscsi_tcp.c
index 9260b1c..27f5a45 100644
--- a/drivers/scsi/iscsi_tcp.c
+++ b/drivers/scsi/iscsi_tcp.c
@@ -234,12 +234,12 @@ static void iscsi_sw_tcp_write_space(struct sock *sk)
 	tcp_conn = conn->dd_data;
 	tcp_sw_conn = tcp_conn->dd_data;
 	old_write_space = tcp_sw_conn->old_write_space;
-	read_unlock_bh(&sk->sk_callback_lock);
-
-	old_write_space(sk);
 
 	ISCSI_SW_TCP_DBG(conn, "iscsi_write_space\n");
 	iscsi_conn_queue_xmit(conn);
+	read_unlock_bh(&sk->sk_callback_lock);
+
+	old_write_space(sk);
 }
 
 static void iscsi_sw_tcp_conn_set_callbacks(struct iscsi_conn *conn)


