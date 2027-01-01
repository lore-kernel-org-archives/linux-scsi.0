Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798783447;
	b=E9+TEI/DBWwvX8CIhIB0vSBJQl2ceRWSTaHUyPwzPnuenRvGpAEWok0jRCLKrC45ku22
	 iSSD0mG/MYYZHcAiFoVT+2xBGWbzEcl5yF2/P6SSUKfhN2Jpz2HI1tWl2f/N6Yi/PuF0A
	 lxb0nzxblCSoY3fCd489C10Z8a+2fzo2IlhgRAgqWBhXgCgf6h+zYzTGAtSrvGx8v7/b3
	 uKlRHOKC1cnrqJXuHtIygRsHvdBfj2qfHUISVsCWrb+MY81hiYwWAmp0P7mSi8LRP18ZI
	 AwrGON+bn3J9G8B/ZYQmUhRc9xQ/XX2Uj5Usu1Ez5GhzYQ+gCQHbAW4+YiaT71sWDhw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798783447;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=y7Tebh+3edqXJ0btLxXm/GrpKwRsh/l6vRg7dmpIj4M=;
	b=g2ckeDL6SGlVuLAszufzXCyHRAIeVadsxSD20w0c/0+kZe+ay3EDQc8XUEs/uH4Lymx8
	 Ilxfl4f6ARPVEkxARLN1GrjG77jQsHK4ai5i77FEhQ+V43UtlvLhAQF+p3SCqZAt7Mq4c
	 tdqgnQ/LgW5dObQ4jYh1Me/KQmQXB8OlA9+Z0J4mstzhPc4yT9SCrXErTO7c431cEVLBw
	 D+fE21b9BBlYQUc0CUwG1Jpriowap4SYeJtyNqISd1p44ax2m3bdZNIkyp0cZ2rOaDse3
	 aFNJxeVp7VWEmO2Wb75L4xICZc+IHxHJpcagiCigNc6uz3l7uY1zZaKSCZ8mJYcvtkg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=NDexiZIU;
	arc=none smtp.remote-ip=209.85.216.42
Received: from mail-pj1-f42.google.com (mail-pj1-f42.google.com [209.85.216.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CECC2606A31F
	for <linux-scsi@vger.kernel.org>; Fri,  1 Jan 2027 06:04:06 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CECC2606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=NDexiZIU
Received: by mail-pj1-f42.google.com with SMTP id 98e67ed59e1d1-3b9b78c0fffso5440929a91.2
        for <linux-scsi@vger.kernel.org>; Thu, 31 Dec 2026 22:04:06 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798783446; x=1799388246; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=y7Tebh+3edqXJ0btLxXm/GrpKwRsh/l6vRg7dmpIj4M=;
        b=NDexiZIU8kAlOtHppRM3BGiYL0g2CN1LfRMa9uUfgyp+CVoA6CqffCzM+YExfLaxKh
         0dccNCKTxnWDfVdxHF+oFanR2q8fVIxwmD8tiUdh0VfbqKHkcpCyCRGso53T129Yhwsf
         2g4LTHmzrJJg9Zuv7ihMMmHksTLT7pLRCddpEdQ6HVCUMlNyus5FKKALn+P2GGtixgoY
         nswjCS8zSkGMIq6WRIVIV2UfSwfgAUiY2iqp1HGa1jh34ZuxRh0nFZtYsa/Y2CPX65jS
         y/RnLECiJrqKJwPxQZRa8mLvC2hNg5hyaKl2Zxd5jZhFYrinr3GB7/dqwZxTY+KjQwnR
         YeOw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798783446; x=1799388246;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=y7Tebh+3edqXJ0btLxXm/GrpKwRsh/l6vRg7dmpIj4M=;
        b=KwXveiN1OiKimbrQTJD0dSvK0zsMdimZWsZgcutSPdP0DasoPtSPH33Oh4sye+swId
         L47PfZfRK5cO7RUuEiiN0BrxLnEYPWIYWAgzNY5FN+HSeDgPaj7clII1IK82nHjFyG6t
         WCJo+4FI4Ugs6VHN7Z9VhrB9BRx1QhhCILvGAITsdrPiHVsxMB8K0aIt9IUkP6SNcHiS
         5BDg5oK+hRpJvwZKTdXNkQii/sinaBuH6Uy/qncpmfnNSsW3PrhDkaXd4oUo/4SoRign
         H/k59h2SsWsnHYhwfYXWzx2fASXcBuJBaLAXbw/hUjVVq4f0M0HUHg8lowpLmNcXwhTI
         263g==
X-Forwarded-Encrypted: i=1; AL+hErFFPQZjcQq6zXlU74+IQ8lWu8EfDAxZlu5/5KgOrCvU6SLUN/JF1RtJGjlcjxyyP9oE+htUsGITMUdk@vger.kernel.org
X-Gm-Message-State: AB4q+uGbEU4iGasoEsKiqCvZ+43RfW/lb6FB8R36NTbzrhRiLj0bWcHn
	tqcynec3Ujdk9SIA/8RAiI7odpmW/NDX5q/q0HLCayMXsOt6R7K035dF
X-Gm-Gg: AZFdTZceiPb3P2tx1011A4AcNEkDr/gpy1IXRcpOyD8pOLAPmfZus4B4KlxHwAXWFr+
	ylsrWNohmDqWG90OnEBDsCblb2IJvRKccGjyIiIOHWj3jY8aq/uhjLGBrowMSjZQp3PIdybr6o5
	U3AO6xA74pZau7dwrNgQrFJ9uV1kM/NGaIDZK54AixCNHTHMm1006oTCjYTinynZTbVSkDDL7H0
	s45EMfS1MmpLc63i8Zu2JUdY+Yl69yZyeBJPMkuGIes6C1NGjMjtADPxaUb6b49c+NKqgC/KxAw
	H8dNgM4uUYO+lfCRvg/2iTKlMNpu79OF4WVpPeztXUc1M0fDVd8VdLck/yX9JUnYx7NbEVPd+Hu
	asfTR2u6nKr30UWoWZ7WY4DvAUqlWhpYrmKxqQfQuzgrUitilwETA2ESHGeIaGUUzARDpY5VZwv
	SXTA9qeg+a4/ERxsKn6wr9WyToJtzk3o5scdG2lN43X8OlEmb7znAW5Ph62qe72lOqaofUPH+KT
	adGkm2Qjdk/mS4xCnIRx5FReIZf84dTTNHqbTCueaqfQ42+9kSXP7CDT2hMQYRf3EpaUgznU2ED
	otjc/PfLQbD7kdev3ZRn+hNC5W/cNffR+Vl4DeU0Jv2irbNh10Fuz4Qo
X-Received: by 2002:a17:90b:1c09:b0:3ba:d4f:77e8 with SMTP id 98e67ed59e1d1-3bbbbbcc91dmr26241572a91.67.1798783446038;
        Thu, 31 Dec 2026 22:04:06 -0800 (PST)
Received: from cqian-s3.. ([175.159.214.250])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3bb6afbecfesm63596904a91.17.2026.12.31.22.04.03
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 31 Dec 2026 22:04:05 -0800 (PST)
From: Ginger Li <ginger.jzllee@gmail.com>
To: Lee Duncan <lduncan@suse.com>,
	Chris Leech <cleech@redhat.com>,
	Mike Christie <michael.christie@oracle.com>,
	"James E.J. Bottomley" <James.Bottomley@HansenPartnership.com>,
	"Martin K. Petersen" <mkp@kernel.org>
Cc: open-iscsi@googlegroups.com,
	linux-scsi@vger.kernel.org
Subject: [PATCH] scsi: iscsi_tcp: Do not use sk_user_data in the receive work
Date: Fri,  1 Jan 2027 14:04:01 +0800
Message-Id: <20270101060401.1180015-1-ginger.jzllee@gmail.com>
X-Mailer: git-send-email 2.34.1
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

iscsi_sw_sk_state_check() explicitly suggests that it must be called 
with sk_callback_lock. However, in the data receive work, this is not
the case since iscsi_sw_tcp_recv_data_work() only uses lock_sock() to
protect the socket, as shown below. This can lead to the following
race on sk->sk_user_data:

  CPU0 iscsi_sw_tcp_recv_data_work() CPU1 iscsi_sw_tcp_release_conn()
  lock_sock(sk)
  iscsi_sw_tcp_recv_data(conn)
                                    iscsi_sw_tcp_conn_restore_callbacks()
                                      write_lock_bh(&sk->sk_callback_lock);
                                      sk->sk_user_data = NULL
    iscsi_sw_sk_state_check(sk)
      conn = sk->sk_user_data
      conn->session->state
        -> NULL pointer dereference

Since the receive work does not use sk_callback_lock, this patch removes
the requirement from the comments for iscsi_sw_sk_state_check(). The fix
strategy is rooted in the fact that the iscsi_sw_sk_state_check() callers
have all acquired iscsi_conn, so just pass it to the function instead of
re-acquiring it inside iscsi_sw_sk_state_check().

Found by an experimental static analyzer for concurrency bugs. The
bug was further examined through source-code inspection.

Fixes: f1d269765ee2 ("scsi: iscsi: Run recv path from workqueue")
Signed-off-by: Ginger Li <ginger.jzllee@gmail.com>
---
 drivers/scsi/iscsi_tcp.c | 13 +++++++------
 1 file changed, 7 insertions(+), 6 deletions(-)

diff --git a/drivers/scsi/iscsi_tcp.c b/drivers/scsi/iscsi_tcp.c
--- a/drivers/scsi/iscsi_tcp.c
+++ b/drivers/scsi/iscsi_tcp.c
@@ -104,18 +104,19 @@ static int iscsi_sw_tcp_recv(read_descriptor_t *rd_desc, struct sk_buff *skb,
 
 /**
  * iscsi_sw_sk_state_check - check socket state
+ * @conn: iscsi connection of the socket
  * @sk: socket
  *
  * If the socket is in CLOSE or CLOSE_WAIT we should
  * not close the connection if there is still some
  * data pending.
  *
- * Must be called with sk_callback_lock.
+ * The receive work does not hold sk_callback_lock, so sk_user_data must
+ * not be used here.
  */
-static inline int iscsi_sw_sk_state_check(struct sock *sk)
+static inline int iscsi_sw_sk_state_check(struct iscsi_conn *conn,
+					  struct sock *sk)
 {
-	struct iscsi_conn *conn = sk->sk_user_data;
-
 	if ((sk->sk_state == TCP_CLOSE_WAIT || sk->sk_state == TCP_CLOSE) &&
 	    (conn->session->state != ISCSI_STATE_LOGGING_OUT) &&
 	    !atomic_read(&sk->sk_rmem_alloc)) {
@@ -148,7 +149,7 @@ static void iscsi_sw_tcp_recv_data(struct iscsi_conn *conn)
 	 * unmap it now. */
 	iscsi_tcp_segment_unmap(&tcp_conn->in.segment);
 
-	iscsi_sw_sk_state_check(sk);
+	iscsi_sw_sk_state_check(conn, sk);
 }
 
 static void iscsi_sw_tcp_recv_data_work(struct work_struct *work)
@@ -202,7 +203,7 @@ static void iscsi_sw_tcp_state_change(struct sock *sk)
 		return;
 	}
 
-	iscsi_sw_sk_state_check(sk);
+	iscsi_sw_sk_state_check(conn, sk);
 
 	tcp_conn = conn->dd_data;
 	tcp_sw_conn = tcp_conn->dd_data;
--
2.46.0
