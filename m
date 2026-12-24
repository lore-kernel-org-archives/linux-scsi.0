Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.177
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798075992;
	b=0dK8HvvYh/SvPH14N+VlXqJ+8TH1XZ8OsHOzrnV+x1EtjUsLSePG53csz8GuymFYq6ET
	 aLR3BVqh/we6J2rQj6fGI1IB9bbz6VtBs7J1oHdXgr9Kg3ZT2YIVbK/tmVTsspSzv2L+8
	 hOvnSrzb90PykL6y7nSZZH2F1mkS6ahStoD4bCRGZxWi+gNliYcjzxqmYMyaRdOGHxdkE
	 EMrU/IGQGxqaq5gBI6xIqiceabHT0whuS3Oi/wKP+y/a4SSVN9lLkyjtJYx6Nmez/pW/d
	 udJYt54LP8jK4c9HoWRhQakFnB2MEfWvN0+P9Em0wlJ5vCFcFoyRu6ei/ulNs1K6fcw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798075992;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=ZoJx5Ea7RzDaKJ5HMWBFUs4umHTkBg8SgDtZJ9u19Uk=;
	b=jkHu/7Z/CR74wBJ49HWaFe2Kg0vFnp6YLXCl41W3lbsYBfvyr+gKPl8zG/FqW0XJwlA8
	 h5rhtZo+f/vOHjc5qlPNWLCUSl+6CID5A24XCCN7xYWJaJpcPzROOnXw8iZLepSV8Af2I
	 IcOU4EofMu+ibT9FmVG5lHzbSa1abPZXpdY0sqh9yQgOcQE7FLrZmJ4wtI6eO/FdUMrF/
	 YaCsLL+4W2x5Pr7MIoU6+DUVyMdilSjgWVg+Dtr5k3XS4GXNGGeN6I0Dub0OntZ5rTjSc
	 1wcqQMAllpq8n3TaLo/ujtGpOAeNl8NII4r+5vGSCAl6FNWU9T2NbgIeCYyu7eUtTLw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=QaZUNJ7e;
	arc=none smtp.remote-ip=209.85.210.177
Received: from mail-pf1-f177.google.com (mail-pf1-f177.google.com [209.85.210.177])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 46756606A333
	for <linux-scsi@vger.kernel.org>; Thu, 24 Dec 2026 01:33:12 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 46756606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=QaZUNJ7e
Received: by mail-pf1-f177.google.com with SMTP id d2e1a72fcca58-8e62bd929acso1169031b3a.1
        for <linux-scsi@vger.kernel.org>; Wed, 23 Dec 2026 17:33:12 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798075992; x=1798680792; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ZoJx5Ea7RzDaKJ5HMWBFUs4umHTkBg8SgDtZJ9u19Uk=;
        b=QaZUNJ7eobjItsZ6ZT5uacpztMWIt3VDA85Agu1WaV+7kjiCef+C5uu86GjXsHJ3bW
         picqtM8Qs0y5BCOpzW9KtkO8v6TPi0kWEaf5if3Re6KGGehrdcPhjm9OKySFUU+KofxA
         Pjb+4WVdZTtEdeDJS7dWiwC1DqpKo6QaI0T/fk8hryHnbdqdgfehcJQ4ZYnpKN9fWYEk
         NhYY4TrCzAnhjUuKgOUGyeWWIHbw6+q0DhieF9Mw+wLn6dTVtcTwDyLfoxEOOP87qkLz
         2r00b9mpoaLcIU1vd8FPib1yIEmSxJp8SEUeKRz86wfGkORq1tPvkM/wdGhd8xXnSkqa
         tdyQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798075992; x=1798680792;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=ZoJx5Ea7RzDaKJ5HMWBFUs4umHTkBg8SgDtZJ9u19Uk=;
        b=mep5YFaUZ3UcCUlcqBbwV8KsUvVE7YdYxRZTm/UP/vsgIojmdZz+NQ1d7TsIsw/RE8
         4fqNFmBURKPaZ/f0AxvgF40zaFXw5FlAsSwcdiij389t+qovEWitHzh4xH1Igj3QFBds
         OuXNaZvG3owk5GHqkmW/dxASeLD2IQeVfpvAKefKkha+LoVCey4UNzkC/Yb+Tcp+kCWD
         G4cVMJjX1hygt2+NL+ZZmz4j9MCXsa32e949vHQ18fb/pxJsWxyovDOQT7vjRjRyniv+
         81hVr4ijnWV7z8aBnRbUr2lZjoTzTJqHzM6x9+PZQquOGujHVjx0KlZqz2uLE2jT5vC3
         IHAw==
X-Forwarded-Encrypted: i=1; AL+hErEFCObB5Ky7fCIRpGfzwbWA+wOIoSRDnl5vXtMSnq6odfrOSGFStAfdDLh0gPUZA0vWB6GHfpiPe49n@vger.kernel.org
X-Gm-Message-State: AB4q+uFTT7TLvs6Wy4Y6Fcbgdp6e/GFp85CxQp7/l2hXykBh+4+R4tUv
	nz+GD9jQrn2N5rNwssiHFX366eJkDk/CWP7asTsXvzVLWlLPmJh8J6FQ
X-Gm-Gg: AZFdTZdD/Cw6lmNiuSFFEBOhoCj0H582Idq9B6w9qE6FuUprMkpNlOo2WaUDyJiBoRk
	4YKVvpllLOgxcTsCZ72b62nE2GEtzfAH9MCXEabHu/dEx0busTmyFWSjWlCTeWeyi86T7f/fMRa
	Dp8pWCxItd5mcnxNf7jCnnF8D+wHSKgeQh/JqLLhU4UmfzptoP9Lo1NU4u08TLCflPBXCvm6hc4
	H9R8WDSWmVQIF2kZ/NH7siWnm+TemEL63tfh0Zj4+rxFYwB90vxut5Fg1d0QtBGqFyDkNa4Fkbm
	n+py3ciNlW8oibY3pPiNzVAhPdPbNbL7PLC2631LANpqVIWq2PSaCDWqMl0Rpo016Bp+aER2o4m
	eK9Ct+e6NfuwDVHwxBWkkwXF6NHwUVbFkV4F1JPDvnL8XOVjgcf9JObNKU3/psAluFtAPdXh3GR
	iTPtC9AcBj6w+34KM7npKfwirY7jjXJbRSGtH5uSmRPEk1GqCHOIOY2VM/5CL38C2yESlCLUxfZ
	tyzjdBMvF+U747eGw2ypVYpmXfVVBh/v2bGwD5B5IBKu6hGwAJL8u/FG/s9pcuQcGwA3hloNWPG
	is3v0Y00ptQLy+ojYqh5EZlLhl1ElNcNztIAcz4/6QCkda0VHdrPIjNGaS6BaMpjp2+KtAZJxSG
	U42ezHs6rgiX4/U9z1XatpsVSQnM4kTbIOIFJgZZkm3ZMzVJXj7JQQbKDPQiDGhsgHnvHqO9dnD
	30c2yh4zd/dcibXCJRxB8DhIGvVu4aOlDOnSIdgBsvXR2K1g+TtIQLlnKPU9TdFRuUBUmu2aWH7
	edv9+AMgm/E9GyTDRS/hP++CjZ461J5Sti4uKn0zDdSV3GdbXxRiLCdx1OXLYA0zEtQRsYzrL8q
X-Received: by 2002:a17:90a:1042:b0:3bb:c3bb:ce15 with SMTP id 98e67ed59e1d1-3bbc3bbd588mr3646459a91.20.1798075991425;
        Wed, 23 Dec 2026 17:33:11 -0800 (PST)
Received: from localhost.localdomain (14-201-175-51.tpgi.com.au. [14.201.175.51])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b9c41db686sm22905370a91.10.2026.12.23.17.33.08
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 23 Dec 2026 17:33:11 -0800 (PST)
From: Daniel Wade <danjwade95@gmail.com>
To: "Martin K. Petersen" <mkp@kernel.org>
Cc: Maurizio Lombardi <mlombard@redhat.com>,
	Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>,
	Sujal Tuladhar <sujaltuladhar1231@gmail.com>,
	Rongen Wang <security@nitrohex.com>,
	linux-scsi@vger.kernel.org,
	target-devel@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH v3 3/3] scsi: target: iscsi: don't attach a connection to a closing session
Date: Thu, 24 Dec 2026 12:02:41 +1030
Message-Id: <4c00176f95a97fba239bb344e2acfbaca0736423.1798073391.git.danjwade95@gmail.com>
X-Mailer: git-send-email 2.39.0.windows.2
In-Reply-To: <cover.1798073391.git.danjwade95@gmail.com>
References: <cover.1798073391.git.danjwade95@gmail.com>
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

iscsi_login_non_zero_tsih_s2() checks that the session isn't being torn
down and takes a usage count, then the login negotiation starts. Nothing
checks again when the negotiation is done.

If the last connection goes away in between, iscsit_close_connection()
calls iscsit_close_session(), which waits for that usage count.
iscsi_post_login_handler() then attaches the new connection and drops
the count, the session is freed, and the NOP-In timer of the new
connection uses it:

  BUG: KASAN: slab-use-after-free in iscsit_allocate_cmd+0x6e3/0x790
   iscsit_handle_nopin_timeout <- call_timer_fn <- run_timer_softirq
  Freed by task ...: kfree <- iscsit_close_session
                     <- iscsit_close_connection
                     <- iscsit_take_action_for_connection_exit

MaxConnections doesn't prevent this, nconn is already 0 by then.

Check again under conn_lock, which iscsit_close_connection() holds when
it decides to close the session, and refuse the login if it is closing.
ISCSI_TF_EXPIRED doesn't need a check here because the timer no longer
expires a session with a usage count.

Set TARG_CONN_STATE_LOGGED_IN after the check. The kthreads are already
running at that point, and they leave the cleanup to the login as long
as the connection is in TARG_CONN_STATE_IN_LOGIN. Apply the negotiated
parameters and count the login as successful after the check too.

Fixes: e48354ce078c ("iscsi-target: Add iSCSI fabric support for target v4.1")
Cc: stable@vger.kernel.org
Signed-off-by: Daniel Wade <danjwade95@gmail.com>
---
 drivers/target/iscsi/iscsi_target_login.c | 45 +++++++++++++++++------
 1 file changed, 34 insertions(+), 11 deletions(-)

diff --git a/drivers/target/iscsi/iscsi_target_login.c b/drivers/target/iscsi/iscsi_target_login.c
index 52cb29d..b63feb8 100644
--- a/drivers/target/iscsi/iscsi_target_login.c
+++ b/drivers/target/iscsi/iscsi_target_login.c
@@ -674,23 +674,31 @@ void iscsi_post_login_handler(
 
 	iscsit_inc_conn_usage_count(conn);
 
-	iscsit_collect_login_stats(conn, ISCSI_STATUS_CLS_SUCCESS,
-			ISCSI_LOGIN_STATUS_ACCEPT);
-
-	pr_debug("Moving to TARG_CONN_STATE_LOGGED_IN.\n");
-	conn->conn_state = TARG_CONN_STATE_LOGGED_IN;
-
 	iscsi_set_connection_parameters(conn->conn_ops, conn->param_list);
 	/*
 	 * SCSI Initiator -> SCSI Target Port Mapping
 	 */
 	if (!zero_tsih) {
-		iscsi_set_session_parameters(sess->sess_ops,
-				conn->param_list, 0);
-		iscsi_release_param_list(conn->param_list);
-		conn->param_list = NULL;
-
 		spin_lock_bh(&sess->conn_lock);
+		/*
+		 * The session may have started closing during the negotiation.
+		 * iscsit_close_connection() decides that under conn_lock.
+		 */
+		if (atomic_read(&sess->session_fall_back_to_erl0) ||
+		    atomic_read(&sess->session_logout) ||
+		    atomic_read(&sess->session_close)) {
+			spin_unlock_bh(&sess->conn_lock);
+			pr_err("iSCSI session is closing, failing login on CID: %u\n",
+			       conn->cid);
+			/*
+			 * Still in TARG_CONN_STATE_IN_LOGIN, so the kthreads
+			 * leave the cleanup to us.
+			 */
+			iscsit_stop_kthreads(conn);
+			iscsit_dec_conn_usage_count(conn);
+			iscsi_target_login_sess_out(conn, zero_tsih, true);
+			return;
+		}
 		atomic_set(&sess->session_continuation, 0);
 		if (sess->session_state == TARG_SESS_STATE_FAILED) {
 			pr_debug("Moving to"
@@ -708,8 +716,17 @@ void iscsi_post_login_handler(
 		pr_debug("Incremented iSCSI Connection count to %d"
 			" from node: %s\n", atomic_read(&sess->nconn),
 			sess->sess_ops->InitiatorName);
+		pr_debug("Moving to TARG_CONN_STATE_LOGGED_IN.\n");
+		conn->conn_state = TARG_CONN_STATE_LOGGED_IN;
 		spin_unlock_bh(&sess->conn_lock);
 
+		iscsit_collect_login_stats(conn, ISCSI_STATUS_CLS_SUCCESS,
+					   ISCSI_LOGIN_STATUS_ACCEPT);
+		iscsi_set_session_parameters(sess->sess_ops, conn->param_list,
+					     0);
+		iscsi_release_param_list(conn->param_list);
+		conn->param_list = NULL;
+
 		/*
 		 * Stop the old timer before @conn can go away and start a new
 		 * one.
@@ -738,6 +755,12 @@ void iscsi_post_login_handler(
 		return;
 	}
 
+	iscsit_collect_login_stats(conn, ISCSI_STATUS_CLS_SUCCESS,
+				   ISCSI_LOGIN_STATUS_ACCEPT);
+
+	pr_debug("Moving to TARG_CONN_STATE_LOGGED_IN.\n");
+	conn->conn_state = TARG_CONN_STATE_LOGGED_IN;
+
 	iscsi_set_session_parameters(sess->sess_ops, conn->param_list, 1);
 	iscsi_release_param_list(conn->param_list);
 	conn->param_list = NULL;
-- 
2.39.0.windows.2

