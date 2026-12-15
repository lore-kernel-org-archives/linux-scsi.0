Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797308065;
	b=u9DSdd8fk8jVhgN8c5rd/rjQlZDmI6LJmkNs3Xb5M2qW3UTGACBmU7u5FV+vv1ezYzLE
	 ib/daoPYHTx3XcpswbYBTuaZ5llaGiRZiw3NqJkeYaU1WJkHuYMItnVlz6oorxBBL7dCm
	 RdQ133PbuacxVapaDPOcix0UF1mhnyA84/iThYzBrHeU5bhKFMPxvCaQBR1XBLG0x/+x+
	 hFzTawW9+sP13DVF3epidrdod00+nLofKmefcaWE+s7nv2q4ju+m5+O+80pLuK7UmpCeI
	 l3iDDp3NrJBNtRAp7Zv8Vf2Gnpy9H9xK7b969xVuFiWu8c+G31vVYZNGAupIymjeVdg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797308065;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=SPyRfx5LAUuwsD5mpGbEKG+xQpjq/4aQsSaJowRUvf0=;
	b=GFjV70aDZRaTZ0+sEoV+G40oHk+9NeFhLEDPUTmuvHQy7KjF0l0j1BS7no6DbS3TTfc+
	 OzosEyE1UcD0oF5rmjg2CFx8iBbjcGCaU90iLGHXsFvblL92r897YQkEUpUAl3RNJPQ0a
	 CZDTudQYJQoRbHLvi+KNFSpb1pEg5QxMFiYndVf8c1UnnkHRvY4D44Vvxic5tCYnwSt44
	 WxOj/uN4tmRvU8UeOQnTY8CrvutXujY8R97r88sCBxg6hEtPBzPIHlJ7MdwTCxWTWGyDh
	 xfKPcb6PPvE8mq7RoG72u/oJWeZ8GnZC51fzd3Kz6cP0j4/frJyCfBg9pIqucRr0wYQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=e61nsV2f;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B2A0F606A6A1;
	Tue, 15 Dec 2026 04:14:25 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=e61nsV2f
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C2D7F1F01569;
	Tue, 15 Dec 2026 04:14:24 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797308065;
	bh=SPyRfx5LAUuwsD5mpGbEKG+xQpjq/4aQsSaJowRUvf0=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=e61nsV2fc2nwdqZkRMnRaoH9CXKUfnkZIH86ArMc1WpbhA8hKCYfG5j+rrNqhG1Zr
	 pvDF6RnTGJ0hYLagGzEG2LZEManBoqid+O1DQzyZdBotfIiuJQWbsG2eTe+n5/1uJp
	 eQQu1q6Z5km2M6PImBgDl055fcU875PbWel1aeLSt6dzS3kcg7SoU4f0Km/ogX48c5
	 t09Y1cDSuvndaRQWp+DuNrT8soXr31EcXOL3wY7qR0zymIbX6MFhe0F6xN/QLukLwF
	 LhDaxE3seFpjbNmXDZRz0uVk0AqIol7MHF37RdB8BWRPOh2Um/4zTzUnagIP7Q/wKY
	 2cLUtayBh1eIA==
From: "Martin K. Petersen (Oracle)" <mkp@kernel.org>
To: Mike Christie <michael.christie@oracle.com>,
	"Martin K. Petersen" <mkp@kernel.org>,
	Yu Zhang <yuz08559@gmail.com>
Cc: target-devel@vger.kernel.org,
	linux-scsi@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: Re: [PATCH] scsi: target: fix list corruption in core_alua_free_tg_pt_gp()
Date: Mon, 14 Dec 2026 23:14:02 -0500
Message-ID: <179730176505.1442515.18203209308675188451.b4-ty@b4>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261019033532.73575-1-yuz08559@gmail.com>
References: <20261019033532.73575-1-yuz08559@gmail.com>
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
Content-Transfer-Encoding: 8bit

On Mon, 19 Oct 2026 13:35:32 +1000, Yu Zhang wrote:

> core_alua_free_tg_pt_gp() moves every se_lun off the group being freed
> and reattaches it to the default group.  For each lun it removes the
> membership link under tg_pt_gp->tg_pt_gp_lock, drops that lock, and only
> then takes lun->lun_tg_pt_gp_lock to call __target_attach_tg_pt_gp().
> 
> lun->lun_tg_pt_gp still points at the group being freed across that gap.
> A concurrent core_alua_store_tg_pt_gp_info() holds lun->lun_tg_pt_gp_lock
> across both the detach and the attach (via target_swap_tg_pt_gp()), so it
> can move the same lun to a third group and re-add lun_tg_pt_gp_link to
> that group's list in the window.  When the free path then runs
> __target_attach_tg_pt_gp(), its bare list_add_tail() links the
> already-linked node a second time, corrupting both lists; the lun's
> group pointer is also overwritten and tg_pt_gp_members is decremented
> twice.
> 
> [...]

Applied to 7.5/scsi-queue, thanks!

[1/1] scsi: target: fix list corruption in core_alua_free_tg_pt_gp()
      https://git.kernel.org/mkp/scsi/c/3e1bf05e8a5c

-- 
Martin K. Petersen
