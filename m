Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798634206;
	b=t/mu8Mv+g77PTPvIlrd+l1DeyIsPTf+9HNx5Hk1zfc+2dXNk15Tjbj8XuQwHJvVUOfFz
	 Lv6PpcxinaR6gVnOdOJyi12wRCRoEI50kbgB8Grmo8cebutkEXOh87sFj6zCtpAXIFVjx
	 Ro/IhSj6NbGmVS7O5qoepaW0kP3Ro0q3TsnmDRxpurtM58gUW2cSpdy28v52Q2kOJf/X5
	 FiTTG0HX0rt8zxH9z0cylsjgn/BmGNxsBzykXRjKPkkvH7NNLTBUgsXGg6lXO8cTv4kf0
	 rjpT0KRbWuMjTdILIBFc6F6a0Pq1nhKpEl+cSr6DYJ51NPVzts6/8+CZw7ykUsFkipg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798634206;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=ALxaa0uywEg4p/AM5T4RCWWFpVH8kZxcJE0Z0ai0hPo=;
	b=jngacRANqRxY6y4LUz5b0rMliAzwXdBAqnRStdLJFDId1Ge0LK1X1PbMYAFUXjQ7WHYl
	 DKwWLkUIEoBbdkcHw/yaDHajN1M1QXEv6qVcu+ohQo6hWf7viAdVGguvr64xxJZgaUDrk
	 2mjT896EM6GUALKAzNPUIC/79KYGTzXf1TwuABG2MChtIdeyhLPoprIdhZQBi6lu+/85m
	 01aV1TqQoxpS+KP3MR5lFtKXABmAnBVm95hAH+WTtOu6lPh66l2vOQULw02bDAkHRCSwi
	 RQM1dGb/Dye2/bjbqCjrdq/Y2J7yx/r31LIGguIfLLGZkGDVXfZRq6uFshD3g+i8h+g==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=SI7baBnT;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B4B3B606A682;
	Wed, 30 Dec 2026 12:36:46 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=SI7baBnT
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1798634206;
	b=Nc+PpsMbp8tGwBbDcbvUcK4mTHuBhIcpYtAXlzqkFEpfNBlRkXCmWWXBUXY+vgBIEhJ1
	 6xyF7jYvkCwfsAIkb6UthYyUM1txbOslxWIAYvHxYr0/oW3WrBqM0wJdUGirdxwKCA0/1
	 hzNJapIVFW6kSrUSIRv0Eq9CAPdSTVTOoefS3s55Q7S7ZMKsixIy3zk4xCjx9fD4WI+dq
	 s47DnIS88PWOBgJUpqTw4x01qGdsSv/WOfRCIp+QVkUgUeynRvg06cwCxLXKMWVDfOKel
	 oCEmzkRJFEPoVarwpwwcjqIRX8tfI1+xpPL8SpkHPj/roVE4QPRHX3Bnj4uzoypbn4Q==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1798634206;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=ALxaa0uywEg4p/AM5T4RCWWFpVH8kZxcJE0Z0ai0hPo=;
	b=CU1kNGWUff4rWcoOp+8xG+qlp7hIFS4w8D8yj+sgN6zk8bTAHYhmy+uw53DLZQMIXEMb
	 C//NDW6lQXYHOnceWQX8salZwnsBVzeMduAhhsZYtlNq6kkx3Edb6Ta4HLYU4Pmpmk6Kk
	 qMvnIXzf20Hgxy/fedTvylyV7Y2DMSiL0fUA33mtW566m6AEpGjDYQk+OB1W5hlBkTGDJ
	 5JTDaNV5vHc9zqOmEthSDUrq8V9JRd9cwR7S8Ublzzn8Bwpr0Aufs8O0RdkEryWV+nGkL
	 PeqjVrl6pX1R+HzcuD+QgJZSTIsRH0TLak5FBlYfDYRevgQaFprRM+p3LEHNZHAxiPw==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 8E27A1F000DC;
	Wed, 30 Dec 2026 12:36:45 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798634206;
	bh=ALxaa0uywEg4p/AM5T4RCWWFpVH8kZxcJE0Z0ai0hPo=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=SI7baBnTb2qVf3Ltbi6FQh9q02hqzz3GH0TOGSZX/QZ7m44xhM8Ok9wn4gVX7k5Aw
	 r9HHnB07nERyAnqLb1vkty1AiN3Ay+1NIW++VJ6qd1O1ExQnzDkmBRWy9lFBT52x2q
	 /ZlRpDm526SDmHlmw9uwy/DDE0A48dYws5/HfS2aOQMpXzBFfw5UYcfnQV7Vo5oJCv
	 sJnl7xeaXf2oTRqPSaLwKIuZP0Uym7g8PYeKFcD88od20BxmnHKTXK2fP3r3K+c5WB
	 4nuiJ2Hz6Xf3jkVbW0fyBMJDgC2Lu26ky4q1mTq55Z6oZPGkzxODkrLcMvGikqj45B
	 GHroOoBS7a77g==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 1A8F158B33;
	Wed, 30 Dec 2026 12:36:45 +0000 (UTC)
From: Sirius Crimson via B4 Relay <devnull+crimson1984.foxmail.com@kernel.org>
Date: Wed, 30 Dec 2026 20:36:38 +0800
Subject: [PATCH 2/3] scsi: ufs: propagate HCE, ICE, and Hibern8 enable
 errors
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
Message-Id: <20261230-ufs-mcq-qcom-fixes-v1-2-dd133bd72a8e@foxmail.com>
References: <20261230-ufs-mcq-qcom-fixes-v1-0-dd133bd72a8e@foxmail.com>
In-Reply-To: <20261230-ufs-mcq-qcom-fixes-v1-0-dd133bd72a8e@foxmail.com>
To: Alim Akhtar <alim.akhtar@samsung.com>, 
 Bart Van Assche <bvanassche@acm.org>, Bean Huo <beanhuo@micron.com>, 
 Stanley Jhu <stanleyjhu@google.com>, 
 "James E.J. Bottomley" <James.Bottomley@HansenPartnership.com>, 
 "Martin K. Petersen" <mkp@kernel.org>, 
 Manivannan Sadhasivam <mani@kernel.org>
Cc: linux-scsi@vger.kernel.org, linux-kernel@vger.kernel.org, 
 linux-arm-msm@vger.kernel.org, Sirius Crimson <crimson1984@foxmail.com>
X-Mailer: b4 0.14.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798634198; l=5296;
 i=crimson1984@foxmail.com; s=20261230; h=from:subject:message-id;
 bh=UxXXWNJ0ok7fKl99zZo0KMz1ZuXC3QZqFggiVdB3qGU=;
 b=4krJWoJsCNcpteU4WQJBqWLmgtbUsWigLJOEbsZI62gOZzp+QQVJtdAK6Rd96r8luLPWfK3fV
 0F7VcN23lwXCHFCX2UNEd1/4UWxaJ44wjHspgJskLRujkyEfmu7L+Fl
X-Developer-Key: i=crimson1984@foxmail.com; a=ed25519;
 pk=Vh5nVWrfRy/LcI5rN1cHSVP6EOgYk0snlrCyp5JKRIo=
X-Endpoint-Received: by B4 Relay for crimson1984@foxmail.com/20261230 with
 auth_id=2052
X-Original-From: Sirius Crimson <crimson1984@foxmail.com>
Reply-To: crimson1984@foxmail.com
Content-Transfer-Encoding: 7bit

From: Sirius Crimson <crimson1984@foxmail.com>

Host-controller enable and inline crypto engine (ICE) setup paths drop
failures and leave the controller or ICE in an inconsistent state:

- ufshcd_hba_execute_hce() and ufshcd_hba_enable() discard errors from
  ufshcd_vops_hce_enable_notify() on both PRE_CHANGE and POST_CHANGE.
- ufs_qcom_ice_enable() drops qcom_ice_enable() return values, and
  ufs_qcom_hce_enable_notify() and
  ufs_qcom_fw_managed_hce_enable_notify() ignore the ICE enable and
  Hibern8 check results.
- ufs_qcom_check_hibern8() returns the raw positive TX_FSM_STATE value
  instead of a negative errno when the link fails to reach Hibern8.

Propagate these errors end to end and return -ETIMEDOUT from
ufs_qcom_check_hibern8() when TX_FSM_STATE is not TX_FSM_HIBERN8.

Tested on Xiaomi MIX Flip (SM8650, UFS 4.0 with ICE enabled).

Codex was used to assist with drafting the patch and commit message;
the changes were reviewed and verified by the author.

Signed-off-by: Sirius Crimson <crimson1984@foxmail.com>
---
 drivers/ufs/core/ufshcd.c   | 16 +++++++++-------
 drivers/ufs/host/ufs-qcom.c | 24 +++++++++++++++---------
 2 files changed, 24 insertions(+), 16 deletions(-)

diff --git a/drivers/ufs/core/ufshcd.c b/drivers/ufs/core/ufshcd.c
index 08cbba9aac97a223b6e378de23994f689979be82..105a8bddbb3de56be38335f1e5f51a9df4659b15 100644
--- a/drivers/ufs/core/ufshcd.c
+++ b/drivers/ufs/core/ufshcd.c
@@ -5218,7 +5218,7 @@ EXPORT_SYMBOL_GPL(ufshcd_hba_stop);
  */
 static int ufshcd_hba_execute_hce(struct ufs_hba *hba)
 {
-	int retry;
+	int retry, ret;
 
 	for (retry = 3; retry > 0; retry--) {
 		if (ufshcd_is_hba_active(hba))
@@ -5228,7 +5228,9 @@ static int ufshcd_hba_execute_hce(struct ufs_hba *hba)
 		/* UniPro link is disabled at this point */
 		ufshcd_set_link_off(hba);
 
-		ufshcd_vops_hce_enable_notify(hba, PRE_CHANGE);
+		ret = ufshcd_vops_hce_enable_notify(hba, PRE_CHANGE);
+		if (ret)
+			return ret;
 
 		/* start controller initialization sequence */
 		ufshcd_hba_start(hba);
@@ -5259,9 +5261,7 @@ static int ufshcd_hba_execute_hce(struct ufs_hba *hba)
 	/* enable UIC related interrupts */
 	ufshcd_enable_intr(hba, UFSHCD_UIC_MASK);
 
-	ufshcd_vops_hce_enable_notify(hba, POST_CHANGE);
-
-	return 0;
+	return ufshcd_vops_hce_enable_notify(hba, POST_CHANGE);
 }
 
 int ufshcd_hba_enable(struct ufs_hba *hba)
@@ -5270,7 +5270,9 @@ int ufshcd_hba_enable(struct ufs_hba *hba)
 
 	if (hba->quirks & UFSHCI_QUIRK_BROKEN_HCE) {
 		ufshcd_set_link_off(hba);
-		ufshcd_vops_hce_enable_notify(hba, PRE_CHANGE);
+		ret = ufshcd_vops_hce_enable_notify(hba, PRE_CHANGE);
+		if (ret)
+			return ret;
 
 		/* enable UIC related interrupts */
 		ufshcd_enable_intr(hba, UFSHCD_UIC_MASK);
@@ -5286,7 +5288,7 @@ int ufshcd_hba_enable(struct ufs_hba *hba)
 			return ret;
 		}
 
-		ufshcd_vops_hce_enable_notify(hba, POST_CHANGE);
+		ret = ufshcd_vops_hce_enable_notify(hba, POST_CHANGE);
 	} else {
 		ret = ufshcd_hba_execute_hce(hba);
 	}
diff --git a/drivers/ufs/host/ufs-qcom.c b/drivers/ufs/host/ufs-qcom.c
index 47fc785612adac7dfa72678654deb4e7dff0f2bd..82db9cc4f35b29f049607dbe7cdeb5a7c9f16e6b 100644
--- a/drivers/ufs/host/ufs-qcom.c
+++ b/drivers/ufs/host/ufs-qcom.c
@@ -157,10 +157,12 @@ static void ufs_qcom_config_ice_allocator(struct ufs_qcom_host *host)
 	ufshcd_writel(hba, config, REG_UFS_MEM_ICE_NUM_CORE);
 }
 
-static inline void ufs_qcom_ice_enable(struct ufs_qcom_host *host)
+static inline int ufs_qcom_ice_enable(struct ufs_qcom_host *host)
 {
 	if (host->hba->caps & UFSHCD_CAP_CRYPTO)
-		qcom_ice_enable(host->ice);
+		return qcom_ice_enable(host->ice);
+
+	return 0;
 }
 
 static const struct blk_crypto_ll_ops ufs_qcom_crypto_ops; /* forward decl */
@@ -317,8 +319,9 @@ static const struct blk_crypto_ll_ops ufs_qcom_crypto_ops = {
 
 #else
 
-static inline void ufs_qcom_ice_enable(struct ufs_qcom_host *host)
+static inline int ufs_qcom_ice_enable(struct ufs_qcom_host *host)
 {
+	return 0;
 }
 
 static int ufs_qcom_ice_init(struct ufs_qcom_host *host)
@@ -445,9 +448,9 @@ static int ufs_qcom_check_hibern8(struct ufs_hba *hba)
 		dev_err(hba->dev, "%s: unable to get TX_FSM_STATE, err %d\n",
 				__func__, err);
 	} else if (tx_fsm_val != TX_FSM_HIBERN8) {
-		err = tx_fsm_val;
-		dev_err(hba->dev, "%s: invalid TX_FSM_STATE = %d\n",
-				__func__, err);
+		err = -ETIMEDOUT;
+		dev_err(hba->dev, "%s: invalid TX_FSM_STATE = %u\n",
+			__func__, tx_fsm_val);
 	}
 
 	return err;
@@ -639,8 +642,12 @@ static int ufs_qcom_hce_enable_notify(struct ufs_hba *hba,
 	case POST_CHANGE:
 		/* check if UFS PHY moved from DISABLED to HIBERN8 */
 		err = ufs_qcom_check_hibern8(hba);
+		if (err)
+			return err;
 		ufs_qcom_enable_hw_clk_gating(hba);
-		ufs_qcom_ice_enable(host);
+		err = ufs_qcom_ice_enable(host);
+		if (err)
+			return err;
 		ufs_qcom_config_ice_allocator(host);
 		break;
 	default:
@@ -662,8 +669,7 @@ static int ufs_qcom_fw_managed_hce_enable_notify(struct ufs_hba *hba,
 		break;
 	case POST_CHANGE:
 		ufs_qcom_enable_hw_clk_gating(hba);
-		ufs_qcom_ice_enable(host);
-		break;
+		return ufs_qcom_ice_enable(host);
 	default:
 		dev_err(hba->dev, "Invalid status %d\n", status);
 		return -EINVAL;

-- 
2.47.3


