Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798075988;
	b=ykjIkkp0SPdFYmDi0zsFb37L7QOT9AWDF8ug5JQf/3opQYpCpplXYYir6MBDrkAviG2P
	 8CVhgZ4JqsB81X7L/6UvlfpuwvbAyMZVGI5Wkrj91Z93dTM2/McNYoflmlEDL1ZvXPy+O
	 SFHqOXIfNs36VOVFdZH/KCITtelFjY8dcFfrrvnLAfOnBMyqn9prhim/fnwUS6h2qsMqz
	 TaCSG+YWxov+dw+AECYovVeyEMgPu970J+d2R9povQoljRh2DVlEHFDepqnLjm4QxIooR
	 R5Lv4x0Eh/2lWRx2v8A/swq+E+U4kg6FD1415V9RebAhwP8+K+lkbPR+/Noa3jFYnVQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798075988;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=531IzUdQlQN9AoHTwUOHj38X3yvaMLFTiJf/usdb1+Q=;
	b=Wj/hQh8yJp7NEkFCKppKYrVCXi3HayHj3PYCRydSm4pxpgg3AMdR0KRvXTANn7JFqJNG
	 ZCAtC8GWfjdakFAtCkS/HYXPJDFpOUlJg0E6OnASE4eyspsBVbI7kU1l26OkjejvswvJF
	 OiVFluDeTo65iy4XkEDjGZQNJt+GWhDe091qeeAa9UACFYRBsxz/EBcd5GHN0nHpsjj1U
	 Qx1UxCMZ8MVF9+C/edflSy6fMWcU+TDPcf8mUbzDqffJkUVhT0WlGelfZrzDKd5675+VX
	 bIy8Lipx/74SFcHqwIYglZjhWNxDORgjFbJqnn0Ya70TWcquwvAlYvw6KdGAGokhblQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=UY2uyyfy;
	arc=none smtp.remote-ip=209.85.216.53
Received: from mail-pj1-f53.google.com (mail-pj1-f53.google.com [209.85.216.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 659A1606A334
	for <linux-scsi@vger.kernel.org>; Thu, 24 Dec 2026 01:33:08 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 659A1606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=UY2uyyfy
Received: by mail-pj1-f53.google.com with SMTP id 98e67ed59e1d1-3b931543721so1411978a91.3
        for <linux-scsi@vger.kernel.org>; Wed, 23 Dec 2026 17:33:08 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798075988; x=1798680788; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=531IzUdQlQN9AoHTwUOHj38X3yvaMLFTiJf/usdb1+Q=;
        b=UY2uyyfyKVeLmuJjsA8swAM3nM9nZNqoEuFqEhZNKx1gxvNSU0i48XRMFMkEGYNacQ
         45mcLFnC696NxvNjXaQcILQAsk/IjLWITz04SGhl3CmOU1elbsjlVrK3zN2ny0zu1Qi3
         evwKCN3h8/qDmQzFzYD/AXfRQxU4EHBmjHVg7ArW6BHE0WBpEsyDywdi7CsAvgeGvHEa
         TqdluRkbYeCxmYhezBu4MZbxHcLF8J84b9afck2u5V5Vy4e+BlaZHPOwLT2fIIzZBYe4
         1bLALETM2wrsqtvCV4mxNKqI9+XqftY1qcULblvzS6Tmbmt5SoNQBWF5iCzq+FfW4xYE
         Ub2g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798075988; x=1798680788;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=531IzUdQlQN9AoHTwUOHj38X3yvaMLFTiJf/usdb1+Q=;
        b=eOlVYwltxgoD3Jn1AT9FZ5uHUkAzISHCHlKD1fvUCuK/3mj8Pet+COowLuY+XIkTSL
         kL4H3XdVn4KpiFJj6VDARYJ9qVjSHqXx+FkMlI1F8Qfkmb7OXd0BOYqxdEDc5QvX5HVg
         XdK+a9aQ89EULB+WnSbjLip73LHggbq505s9Z7mSAUxoo0SW2KIMEtaOY80zSsXqrEnW
         Va/l/hU4BxbHx/8BMtFVD0fBJfZP4sDp+JlinDBPPcEZFyLb+eRu7xkkS5QVBLuqn/xO
         /Mb9zGiXcb1oHwBbz0IZdpocU9DvBMm8YIM118D9QthL46uxSo2Lv8sP8tpaO9xTzWqe
         q7nQ==
X-Forwarded-Encrypted: i=1; AL+hErEeVTAdKDvwWUoBU6fBGYgB16C85M+ysG+ygZGxvLnqFMoAt1BC5tXsSSKRTCfSPEKzNgQ+I3eufGka@vger.kernel.org
X-Gm-Message-State: AB4q+uEC1WmkbCXskv9Qp8Kd62KaN/w8I3TKB8ox4J5Tf5EYGl9h6gWy
	NhegFSPNbES8rYhvGEJ4GgVjF2WPX3JSZzg2vCFdDtD14nD8ZZwxmS28
X-Gm-Gg: AZFdTZdxRPXaiLCZrEQitYrrI3+1tgtMGqXxLJ80iUk4EI+hqZC6EiBO3c55XCzcDgc
	YbqubOKiJ3JWiUUSMztLaJtgLCUcyngpWBXOzdMsMbyFaMU6Uf0dvJXAKXCpnCon4rK1NyZVDAO
	0drZhniLlsh2ZJd83h34FUgXIIpl/aZiy1Jb24Vt4Ug+oi7rxc5cvqD44G911jA84/wXTGMd1YA
	zqI0+ADzu4bS5iofw6d03jfGbb9z8B7keWSirSdCuq8efhox3z9/aMd+sn9q6BJNfNyT439X5bO
	lGSTiKUoFISTlQEk2QCf2Ww3aN36Pp7nUaoFcl96AAtLEExrNtMtFWM9p6TVgYPhTueQ79t/nUY
	AwUJPFZohCOjOa5Zw1pJGxqJlcmdxafpZOQGv1v85TDMUy9g5EQfJSCHGXEmY2ek1gG6E8Au/km
	2GflUIKZWPNGUtqYLiNUmX2FglLeEUUG0+8uK9UcMwuZmFUiqC1ttyY/ltaahgXgBkVmjc7up6S
	lzZ7oqKFp5d34GnjdO2t/yUGLwYJv17unYsKsjwVAZYR5wS2nGD+u1KvEiVzsMudK7JUWLaaEn8
	ID2NbpJ9lyrLZWsHcxnWJYRzXJxwdVA/2Ksh98Cv5ItOvzLKOIB1LktRYeIZJbJ46YP7blLGN7j
	6XXN8sM1z0Ezn3uf2WizhVzUTQm6dk3Qh//pJ2er1I/BcQKL2+34oXiO++hONCsc//kcZ1KhHpO
	Jv7++xubGMzyTOEnIujeoya7TQb4IV8SAcuO77bG/zU9BPCkoZ3GiEB0AVyWcYhsAF3HzrPXXV9
	Yzpqg3zqZF2MxWBiBe/Eqr+QgaiKOp/WNCzJP3HCK9RHNHasymLL+EAqPOHqys/KXjVe7Pe3Kp5
X-Received: by 2002:a17:90b:3ec3:b0:3bc:368:cde1 with SMTP id 98e67ed59e1d1-3bc0368d064mr1082032a91.8.1798075987690;
        Wed, 23 Dec 2026 17:33:07 -0800 (PST)
Received: from localhost.localdomain (14-201-175-51.tpgi.com.au. [14.201.175.51])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b9c41db686sm22905370a91.10.2026.12.23.17.33.04
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 23 Dec 2026 17:33:07 -0800 (PST)
From: Daniel Wade <danjwade95@gmail.com>
To: "Martin K. Petersen" <mkp@kernel.org>
Cc: Maurizio Lombardi <mlombard@redhat.com>,
	Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>,
	Sujal Tuladhar <sujaltuladhar1231@gmail.com>,
	Rongen Wang <security@nitrohex.com>,
	linux-scsi@vger.kernel.org,
	target-devel@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH v3 2/3] scsi: target: iscsi: don't expire a session that a login is joining
Date: Thu, 24 Dec 2026 12:02:40 +1030
Message-Id: <b926f822dfa5d6761820d36c9b7e9370e468c9c2.1798073391.git.danjwade95@gmail.com>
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

A non-leading login holds a usage count on the session until the login
is done. If the last connection logs out while the login is pending, the
session goes to TARG_SESS_STATE_FAILED and the Time2Retain timer starts.
When it expires, iscsit_close_session() sees the usage count and returns
without freeing the session. The timer isn't restarted because
ISCSI_TF_RUNNING is still set, and nothing else frees the session, so it
leaks and removing the ACL hangs.

Leave the session alone while something holds a usage count. The login
stops the timer if it succeeds and restarts it if it fails.

A failing login now restarts the timer and drops its usage count under
the same session_lock. Otherwise the timer can expire in between, see
the count and skip the session just before the login lets go of it.

Also stop the timer before the new connection can go away. It was
stopped last, which could cancel the timer that connection had just
started by logging out.

Reported-by: Sashiko Bot <sashiko-bot@kernel.org>
Closes: https://lore.kernel.org/all/sashiko-outbox-215433@kernel.org/
Fixes: e48354ce078c ("iscsi-target: Add iSCSI fabric support for target v4.1")
Cc: stable@vger.kernel.org
Signed-off-by: Daniel Wade <danjwade95@gmail.com>
---
 drivers/target/iscsi/iscsi_target_erl0.c  | 13 +++++++
 drivers/target/iscsi/iscsi_target_login.c | 43 +++++++++++++----------
 2 files changed, 38 insertions(+), 18 deletions(-)

diff --git a/drivers/target/iscsi/iscsi_target_erl0.c b/drivers/target/iscsi/iscsi_target_erl0.c
index 036ddc1..695404e 100644
--- a/drivers/target/iscsi/iscsi_target_erl0.c
+++ b/drivers/target/iscsi/iscsi_target_erl0.c
@@ -747,6 +747,7 @@ void iscsit_time2retain_work(struct work_struct *work)
 						   time2retain_work);
 	struct iscsi_portal_group *tpg = sess->tpg;
 	struct se_portal_group *se_tpg = &tpg->tpg_se_tpg;
+	bool in_use;
 
 	spin_lock_bh(&se_tpg->session_lock);
 	/* A stop after the timer fired takes ->time2retain_fired back. */
@@ -761,6 +762,18 @@ void iscsit_time2retain_work(struct work_struct *work)
 		spin_unlock_bh(&se_tpg->session_lock);
 		return;
 	}
+	/*
+	 * A pending login holds a usage count. It stops the timer if it
+	 * succeeds and restarts it if it fails, so leave the session to it.
+	 */
+	spin_lock(&sess->session_usage_lock);
+	in_use = sess->session_usage_count != 0;
+	spin_unlock(&sess->session_usage_lock);
+	if (in_use) {
+		sess->time2retain_timer_flags &= ~ISCSI_TF_RUNNING;
+		spin_unlock_bh(&se_tpg->session_lock);
+		return;
+	}
 	sess->time2retain_timer_flags |= ISCSI_TF_EXPIRED;
 
 	pr_err("Time2Retain timer expired for SID: %u, cleaning up"
diff --git a/drivers/target/iscsi/iscsi_target_login.c b/drivers/target/iscsi/iscsi_target_login.c
index 77d4d0e..52cb29d 100644
--- a/drivers/target/iscsi/iscsi_target_login.c
+++ b/drivers/target/iscsi/iscsi_target_login.c
@@ -710,6 +710,16 @@ void iscsi_post_login_handler(
 			sess->sess_ops->InitiatorName);
 		spin_unlock_bh(&sess->conn_lock);
 
+		/*
+		 * Stop the old timer before @conn can go away and start a new
+		 * one.
+		 */
+		if (stop_timer) {
+			spin_lock_bh(&se_tpg->session_lock);
+			iscsit_stop_time2retain_timer(sess);
+			spin_unlock_bh(&se_tpg->session_lock);
+		}
+
 		iscsi_post_login_start_timers(conn);
 		/*
 		 * Determine CPU mask to ensure connection's RX and TX kthreads
@@ -724,12 +734,6 @@ void iscsi_post_login_handler(
 		 */
 		complete(&conn->rx_login_comp);
 		iscsit_dec_conn_usage_count(conn);
-
-		if (stop_timer) {
-			spin_lock_bh(&se_tpg->session_lock);
-			iscsit_stop_time2retain_timer(sess);
-			spin_unlock_bh(&se_tpg->session_lock);
-		}
 		iscsit_dec_session_usage_count(sess);
 		return;
 	}
@@ -1127,19 +1131,22 @@ old_sess_out:
 	 * needs to be restarted.
 	 */
 	if (!zero_tsih && conn->sess) {
-		spin_lock_bh(&conn->sess->conn_lock);
-		if (conn->sess->session_state == TARG_SESS_STATE_FAILED) {
-			struct se_portal_group *se_tpg =
-					&conn->tpg->tpg_se_tpg;
+		struct iscsit_session *sess = conn->sess;
+		struct se_portal_group *se_tpg = &sess->tpg->tpg_se_tpg;
 
-			atomic_set(&conn->sess->session_continuation, 0);
-			spin_unlock_bh(&conn->sess->conn_lock);
-			spin_lock_bh(&se_tpg->session_lock);
-			iscsit_start_time2retain_handler(conn->sess);
-			spin_unlock_bh(&se_tpg->session_lock);
-		} else
-			spin_unlock_bh(&conn->sess->conn_lock);
-		iscsit_dec_session_usage_count(conn->sess);
+		/*
+		 * iscsit_time2retain_work() skips a session with a usage count,
+		 * so it must not run between the restart and dropping ours.
+		 */
+		spin_lock_bh(&se_tpg->session_lock);
+		spin_lock(&sess->conn_lock);
+		if (sess->session_state == TARG_SESS_STATE_FAILED) {
+			atomic_set(&sess->session_continuation, 0);
+			iscsit_start_time2retain_handler(sess);
+		}
+		spin_unlock(&sess->conn_lock);
+		iscsit_dec_session_usage_count(sess);
+		spin_unlock_bh(&se_tpg->session_lock);
 	}
 
 	if (conn->param_list) {
-- 
2.39.0.windows.2

