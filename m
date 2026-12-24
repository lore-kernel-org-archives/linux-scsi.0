Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.171
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798075985;
	b=ZEZw/T91wTmxLl8hvcb6iZUm/TxoQrbpbfYLRFim62YOg69QKVG1t1Aoifl/2S0RPwND
	 NI+EN0dXtdOGRffBgSHLp/Tpqnhu/RnOG7wrV8sBlS0znZpvbQ395/sGxlGqfgAWvp0n8
	 eNLfLFlTbPbox/RC6XWyIfvbvuyU840aQTZqYQwc81YTzD4iFSP7MHT1v8oGKJpgMouYr
	 nSlFqbE+cNm35sm5xq577DzQMgcCCIVRGEpbbEiXEY4PBxkqCzqFgUcaAJIijPUKsgqFL
	 sl9/LSoTPq+Fg5G2HKI79L61jEjUJdwlDZ/t06ezo0UyRnGfEkTA5Ph2CYTOyyQ1dxQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798075985;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=Gi/SCZ/8Th6BKN72PTFDoCEW8lZ86RyT1UDSl8itT1c=;
	b=tqQpats2Obov7xZC22/HeCJdxcsrtsyDOLSaDit9M3z/Zxxa2WhUWAfFHyDWsqal/SRm
	 JyWSEyQs32LkXwYOxrBA8oIDIqwX3BqUPKTYanAPiVtVUCmUa7z1GkYHqCORcOSHiF3LP
	 SpU9+i8+A9B9Y3iEaMZZexKOQiyBvQYp3d9H4y/UTSO4I3uXbuqQZ5ZYpBLWo4nspYYq4
	 ZF5LBSpvfemta2EZsLoQT1c4WkhnQq3OAW3GkuLdFoR88Da+WqHwO+xqidw7iGoA9D91d
	 ZI1bS3xN2z9fZ9+07/5LfxSJtwAGlx5J3VkjiiD7aBQ5wsgInhPPVkEog63xePP7wkg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=qkyLpb+W;
	arc=none smtp.remote-ip=209.85.210.171
Received: from mail-pf1-f171.google.com (mail-pf1-f171.google.com [209.85.210.171])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9D414606A339
	for <linux-scsi@vger.kernel.org>; Thu, 24 Dec 2026 01:33:04 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9D414606A339
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=qkyLpb+W
Received: by mail-pf1-f171.google.com with SMTP id d2e1a72fcca58-8f22973cad1so1223862b3a.2
        for <linux-scsi@vger.kernel.org>; Wed, 23 Dec 2026 17:33:04 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798075984; x=1798680784; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Gi/SCZ/8Th6BKN72PTFDoCEW8lZ86RyT1UDSl8itT1c=;
        b=qkyLpb+WSfZ7oXhftiFKwRgUnE3X8zNgXoYt+8gM3QWE8+MkxlFRcXv9vdjuQew2Ic
         XPOaDUkpafsWq6Y2yGEl2SRtTKVTHAO8n/B0W09NgcFvOHClNJTRSskmLGuYKz7gI+ay
         3AsoimyxIZ88D07dt904vljeE6v6AxRvfJzr/FmIdnD/ve2SpVpGmiM+Cu+2wxQcpjo3
         SBONsRrQDYC/+gKmdp5BKF+exKuKmdaDhKOS3O05b2XVm8erE5LkQl1Hf/jgprQivwAp
         Nav8R1GKHCYpIhcnmhNNt4OWzJ+5qurcele0TFsSvx9nVVgoJm+6Ogmq3QTIL52YsRIz
         l6Ug==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798075984; x=1798680784;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=Gi/SCZ/8Th6BKN72PTFDoCEW8lZ86RyT1UDSl8itT1c=;
        b=GBGMmm4LHIH6xYrdg8MC1xOuDUH85ZSceQfQoQLSrjgV0hSlX2QKQtsvxpbiys6W4Y
         CElr6Eh5w3/6iK+1AZNv18Bj9+oD3k0vr0vEJPuM69RdkR7qHCWEl3+r11lt8DVQGYNa
         iXnvxLIoNoX+5ywe/UI+fQ1od9ORONUwJ8a4Wxv6pQnjYDT6YRPNXZU6n0arB2U4/VGI
         +2pFMR6dRMojLVvRYpZK2rDai8jnI727SU8SsVcKoxmv8s+QA70R1m9Ed6DL5n82tedg
         zWCwldrpZl0GtFRE6aUc8RjQvI16BhWO54YoK54444F8KTyDXdfcrmt1nxFE1K+wgwaG
         MSDQ==
X-Forwarded-Encrypted: i=1; AL+hErGgjXMxi9SllH1SXjudxeHeDFPjraJLZf2OHkV0NNCviItyVymI03AiF2F2sCVQQvxvGdiboSNoIBR6@vger.kernel.org
X-Gm-Message-State: AB4q+uHY29Nneo/iDWO+hD+T7cMohOs0bDgBpqWseqi8eeuieXT09dDo
	cBy8jWuioWzSMyGR2RXXha6covoXzorixFblW/zyZ9ykheUV5pZzvb92
X-Gm-Gg: AZFdTZdFWRImYTBdLK27sN5kHD6lNnyB30PmqQ7Rt4pb7Z0pJxV5/uqmtusglqi80hd
	jxYB83LF97BLha5O7TE7ouW/4BU/uALNhYoEnFxZTDNKXJLaKkFICurJB3OS+HT21r6YZceqMNQ
	mHYSqo9Z+r9fjgHDW0A+7bMWftYNBkG+QwCMxyZTIIIAEl5+9mKN4gY5IosDHOVDH57KBBLayrC
	rDrDLVRz4Z+uJpdg4/riUW7ALkkYd1+rhZRpnINq22mTTbAFEN9WuvGkzJMkAu61VYzpW7FqP8U
	BP+Qvpx+QcmQlCJPQUbRL1fe1ETS3xWx5KZRN/bRoLgHK4gEfOzOr+bNPZBYtV8zvab+7y1SiXG
	guXyHHPOoWM1BW2Y3v70Y6QYpw1rvTSPRnxzxMMj7VGxs5NkrxRr1DAnTU4dz1ZUePdrBy91OUQ
	4aEXTQMklu7eGgUe4A2x8/HBXuo5mpvEtpH8XV/2vyiOfQ3LCEhbeULr3nv3dYpQj6DMBkHPUJA
	pAbc2EX8kK8B7KQw14c47K6Fp/JJv2DW6XKBeHaFstOulWoSTFA43hLHGBveYZwh9gUXg95Mvi6
	DjKXh6pRgTtG0XUYakVkJu05wykrohdO6I9thT/BYuhub3v41buypoY0HBguy8ndL1tbN94O0h8
	sA8V0NezKr90FgwseDtGosDSDu8WT4EH7SAQ1IYk9GoP9J8LIpK9c/j4gVFepT8g8c3yB9q9iNt
	CvHB6xZb6oqrq/+KXQh6adOEPH9XWDtNjhXDS15T0NonBYHzf/i2p6PT/FRulv18s/lbyuCn/w9
	hu00NJni/2YZnHqow33m2xqo1nklflJuXflztdInzdqoI9DV9fhXFxvkPcx05xW84TT1DRcUTAx
X-Received: by 2002:a17:90b:4c45:b0:3b9:d165:97e8 with SMTP id 98e67ed59e1d1-3bbbb4a13d9mr6794075a91.10.1798075983866;
        Wed, 23 Dec 2026 17:33:03 -0800 (PST)
Received: from localhost.localdomain (14-201-175-51.tpgi.com.au. [14.201.175.51])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b9c41db686sm22905370a91.10.2026.12.23.17.33.00
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 23 Dec 2026 17:33:03 -0800 (PST)
From: Daniel Wade <danjwade95@gmail.com>
To: "Martin K. Petersen" <mkp@kernel.org>
Cc: Maurizio Lombardi <mlombard@redhat.com>,
	Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>,
	Sujal Tuladhar <sujaltuladhar1231@gmail.com>,
	Rongen Wang <security@nitrohex.com>,
	linux-scsi@vger.kernel.org,
	target-devel@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH v3 1/3] scsi: target: iscsi: factor out iscsit_stop_kthreads()
Date: Thu, 24 Dec 2026 12:02:39 +1030
Message-Id: <43f05f8ba2ac0e5cdef5e10f7420e5312b047020.1798073391.git.danjwade95@gmail.com>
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

iscsi_target_do_tx_login_io() stops the RX and TX kthreads and releases
the bitmap slot inline on its error path. A later patch needs the same
in iscsi_post_login_handler(), so move it to a helper next to
iscsit_start_kthreads().

No functional change.

Cc: stable@vger.kernel.org
Signed-off-by: Daniel Wade <danjwade95@gmail.com>
---
 drivers/target/iscsi/iscsi_target_login.c | 17 +++++++++++++++++
 drivers/target/iscsi/iscsi_target_login.h |  1 +
 drivers/target/iscsi/iscsi_target_nego.c  | 17 ++---------------
 3 files changed, 20 insertions(+), 15 deletions(-)

diff --git a/drivers/target/iscsi/iscsi_target_login.c b/drivers/target/iscsi/iscsi_target_login.c
index fda04eb..77d4d0e 100644
--- a/drivers/target/iscsi/iscsi_target_login.c
+++ b/drivers/target/iscsi/iscsi_target_login.c
@@ -644,6 +644,23 @@ out_bitmap:
 	return ret;
 }
 
+void iscsit_stop_kthreads(struct iscsit_conn *conn)
+{
+	if (conn->rx_thread && conn->rx_thread_active) {
+		send_sig(SIGINT, conn->rx_thread, 1);
+		complete(&conn->rx_login_comp);
+		kthread_stop(conn->rx_thread);
+	}
+	if (conn->tx_thread && conn->tx_thread_active) {
+		send_sig(SIGINT, conn->tx_thread, 1);
+		kthread_stop(conn->tx_thread);
+	}
+	spin_lock(&iscsit_global->ts_bitmap_lock);
+	bitmap_release_region(iscsit_global->ts_bitmap, conn->bitmap_id,
+			      get_order(1));
+	spin_unlock(&iscsit_global->ts_bitmap_lock);
+}
+
 void iscsi_post_login_handler(
 	struct iscsi_np *np,
 	struct iscsit_conn *conn,
diff --git a/drivers/target/iscsi/iscsi_target_login.h b/drivers/target/iscsi/iscsi_target_login.h
index 03c7d69..02c5f6e 100644
--- a/drivers/target/iscsi/iscsi_target_login.h
+++ b/drivers/target/iscsi/iscsi_target_login.h
@@ -20,6 +20,7 @@ extern int iscsit_get_login_rx(struct iscsit_conn *, struct iscsi_login *);
 extern int iscsit_put_login_tx(struct iscsit_conn *, struct iscsi_login *, u32);
 extern void iscsit_free_conn(struct iscsit_conn *);
 extern int iscsit_start_kthreads(struct iscsit_conn *);
+extern void iscsit_stop_kthreads(struct iscsit_conn *);
 extern void iscsi_post_login_handler(struct iscsi_np *, struct iscsit_conn *, u8);
 extern void iscsi_target_login_sess_out(struct iscsit_conn *, bool, bool);
 extern int iscsi_target_login_thread(void *);
diff --git a/drivers/target/iscsi/iscsi_target_nego.c b/drivers/target/iscsi/iscsi_target_nego.c
index 9bd4a6a..cf81620 100644
--- a/drivers/target/iscsi/iscsi_target_nego.c
+++ b/drivers/target/iscsi/iscsi_target_nego.c
@@ -362,21 +362,8 @@ static int iscsi_target_do_tx_login_io(struct iscsit_conn *conn, struct iscsi_lo
 	return 0;
 
 err:
-	if (login->login_complete) {
-		if (conn->rx_thread && conn->rx_thread_active) {
-			send_sig(SIGINT, conn->rx_thread, 1);
-			complete(&conn->rx_login_comp);
-			kthread_stop(conn->rx_thread);
-		}
-		if (conn->tx_thread && conn->tx_thread_active) {
-			send_sig(SIGINT, conn->tx_thread, 1);
-			kthread_stop(conn->tx_thread);
-		}
-		spin_lock(&iscsit_global->ts_bitmap_lock);
-		bitmap_release_region(iscsit_global->ts_bitmap, conn->bitmap_id,
-				      get_order(1));
-		spin_unlock(&iscsit_global->ts_bitmap_lock);
-	}
+	if (login->login_complete)
+		iscsit_stop_kthreads(conn);
 	return -1;
 }
 
-- 
2.39.0.windows.2

