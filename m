Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798405603;
	b=Ow3mbjA+fxxH7ptPfnwMhCyRWR2aChDghri1ZGNBW1jRe3nhKmfFZHOgB/OsTdOcBKTu
	 qsMlgg6UnwjbMjhXYrytrCzzcnzHONpCEwfj0dn6jXXgTj7LOr9+VWI7P1RB0aAcicRTV
	 BjOueHbz1A4azlzrv27fj2wZIjfk79gZg6jYZCavn8sZGrL0DEuOA2Gs1VPYh8YLb319u
	 aoNYZDVcSIg5f6i/xYv9U4Fa5oUTVCOxKQHhQY4KxAs/uzwplgScSV87L8EEoVuKD1CTt
	 WNBppoGpWWnL4tSyiP/jLfFkuE6cHagWEIw3aQthASA3HLdSlJOCSa+Q0RCLem7hg8g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798405603;
	h=Received:DKIM-Signature:To:Cc:Subject:From:In-Reply-To:Message-ID:
	 References:Date:MIME-Version:Content-Type;
	bh=VBe+yZNDvaXmSgMoe35tP3EsqgQoLjTEczIjomD2vB0=;
	b=RUVWVi6963XjCeefe+XNxV4/FLFunpGney1gVfAut/rhZRjmDdByN2G50TzMS7GdhACX
	 Tcv4eRz8XY1VkpWinXAayb/A9+8Ckv2YuO7TUm+w60Ui4DbHzqPSkyM9sSBCg74zOyKDm
	 atbB4Ezf/3RFjrbeZuBVgkix3Pa61p3mm/a6GN+vAIpfKTId8XlLfGXQ5DxIe1iC17Zb0
	 5nkSlA/Xc9PSs5fnY99rLuALb4j35Cy/uEn7s9+gsc7VTx5S8oF2H99PR3kP/abk4tA5U
	 HpaNU2hUMwRhs1Oc3F3NpKe1mS2OWe0cy18YrQflnYQis3Aiu0eW5ko2VPIh1bSQydg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=hhewsxo5;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6E866606A31F;
	Sun, 27 Dec 2026 21:06:43 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=hhewsxo5
Received: by smtp.kernel.org (Postfix) with ESMTPSA id ED32F1F000D9;
	Sun, 27 Dec 2026 21:06:42 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798405603;
	bh=VBe+yZNDvaXmSgMoe35tP3EsqgQoLjTEczIjomD2vB0=;
	h=To:Cc:Subject:From:In-Reply-To:References:Date;
	b=hhewsxo5n+/77iO6RfVgzDS5uvldMKuBe+NzQcX41xhxMtGB93mUQ2pG+Dr4H7eNl
	 oMDaj8gOloarfUWPx4PuiazUqoKdG4iJYEUNPp8fSHwuS6hOy4Jh73Mk59gUeAdcIR
	 pOVFX+4gHGrDUOu6oT2vkaUkBPgW8mlkxDX+MvGaPjaaWlx2B9hp3OwJsXis3VKHo9
	 tGf/ItGFOnQ7bVQxM4U5S8xpBX4HciRHeikkWeZVWDMFTJUN34Z35gDeKvZr/keVp/
	 Zay6wAiv4O0cJcgVWJcqHnbkmrMSNdwnjzx5PJ0AM1CsNaOjrBp0oTgLDlLd+lzQzu
	 lqy/PGJmishZQ==
To: luob87709@gmail.com
Cc: Lee Duncan <lduncan@suse.com>,  Chris Leech <cleech@redhat.com>,  Mike
 Christie <michael.christie@oracle.com>,  "James E.J. Bottomley"
 <James.Bottomley@HansenPartnership.com>,  "Martin K. Petersen"
 <mkp@kernel.org>,  open-iscsi@googlegroups.com,
  linux-scsi@vger.kernel.org,  linux-kernel@vger.kernel.org,
  stable@vger.kernel.org
Subject: Re: [PATCH] scsi: iscsi_tcp: queue xmit under sk_callback_lock in
 iscsi_sw_tcp_write_space()
From: "Martin K. Petersen" <mkp@kernel.org>
In-Reply-To: <179836559395.358.4098647682471268884.iscsi-tcp-write-space-uaf-v1@b4>
Message-ID: <yq17bguv3fs.fsf@mail.kernel.org>
References: <179836559395.358.4098647682471268884.iscsi-tcp-write-space-uaf-v1@b4>
Date: Sun, 27 Dec 2026 16:06:42 -0500
X-Mailing-List: linux-scsi@vger.kernel.org
List-Id: <linux-scsi.vger.kernel.org>
List-Post: <mailto:linux-scsi@vger.kernel.org>
List-Help: <mailto:linux-scsi+help@vger.kernel.org>
List-Subscribe: <mailto:linux-scsi+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-scsi+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-scsi+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain


Bin Luo,

> iscsi_sw_tcp_write_space() drops sk_callback_lock before calling
> old_write_space(), and then dereferences conn in ISCSI_SW_TCP_DBG()
> and iscsi_conn_queue_xmit() without holding sk_callback_lock or a
> reference on conn.

Applied to 7.5/scsi-staging, thanks!

-- 
Martin K. Petersen
