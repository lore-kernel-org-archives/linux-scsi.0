Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798783892;
	b=VV7gjhE7YpoCndfvmda74gnTCGdPGhOw0O0o7wP1pJ7cl/0GDPhkipV3VS1cmkO83eY+
	 /aqiLAOFdWtBAWgTyTKpVbny3k+bXCsKUcl6VnsczB8lN8Rz1wWdbJDXLGx8RT57TIWNj
	 mQKGDclWp63RulANVd+6eM955y77hcB4xzMM2T+QoRx5oaCbw3s5xkIYyxSsX/tjfKJz+
	 JELU4N08BFxeH6L1t+zElBn+2PPkExmaBXnngPBltAU8G4XeSoGuWw7z4ADxBAoeOpBfc
	 vlLnf1NIrM/zxEA1ROAzP/TWCGlItF5g1itzbNb6j9zI0/n5drpVvyoWfABvn0cixUg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798783892;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=0crge3HXaCzZKZKaPeTx+D0OBPMG1b/76hpLKSUuWtk=;
	b=Slhgi14NU/4OtUwFDMMFn+vlUUyD2pA+ZAhCg/kkHV9DGX0JVPZvCYU5bH5LBKvlF0b2
	 guBEu5dNNCjb2gkhJMeB/CQI9tQUK+gSn3Znea6kEzSTPACq+5lR3P1TK094yV5xM4Yyv
	 /hsbu9W15NRt2rSWY8PNSWd2exrxBa4pKfbsI1r/03HLGmUu0m1Gr5nO/rco9mVIU2mxU
	 Y4vZ7fJ+yYSMpppryAp8iO5pypnCCnXUJ2oyuPi3z/uAyCpy9Qu3DFfzxC0okS+htKCNV
	 vQT60X6txks4lG4paWlJmGNm6rwy1ZYxoJHl8rrTe8I5pOss7Zg7HPFTUcuZUYvQthA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Yez81zzM;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id ADD31606A31F
	for <linux-scsi@vger.kernel.org>; Fri,  1 Jan 2027 06:11:32 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Yez81zzM
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 2C8681F000CA;
	Fri,  1 Jan 2027 06:11:32 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798783892;
	bh=0crge3HXaCzZKZKaPeTx+D0OBPMG1b/76hpLKSUuWtk=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=Yez81zzMnR70o3YOqLnQ3geuNfwxDrfARdIlGZ+OQxfSWufDzb0VTPjrURYVnSFIZ
	 Jbd+ta/nf6lGfEB5zZUpuA59xsMUKGIG5gJBaYa++vtB3OHIBF9v3CpgNwVE+wOMiJ
	 tyQ0iHKNboDMVAcXJ4qvuckrAkdC7vqE0LDT9BdUvyoZGOUMWL3L9D5AowtsvvYtHh
	 j3YB9ueeKcnn3jIg9EZFG+m5hZIqoBtUXVI3clKziHf2gCciz0YTSmpXazYH2sG4En
	 MrCriI8Tqs31vs2Aa4Ay4nJo1hCxAVnu1lbvb/3Jc36DtZ5WqahWIR47MfCXVdrnlK
	 7OAlQ+g4Y4Dqg==
Message-ID: <sashiko-outbox-294527@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] scsi: iscsi_tcp: Do not use sk_user_data in the receive
 work
Reply-To: sashiko-reviews@lists.linux.dev
To: "Ginger Li" <ginger.jzllee@gmail.com>
Cc: linux-scsi@vger.kernel.org
In-Reply-To: <20270101060401.1180015-1-ginger.jzllee@gmail.com>
References: <20270101060401.1180015-1-ginger.jzllee@gmail.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Mailing-List: linux-scsi@vger.kernel.org
List-Id: <linux-scsi.vger.kernel.org>
List-Post: <mailto:linux-scsi@vger.kernel.org>
List-Help: <mailto:linux-scsi+help@vger.kernel.org>
List-Subscribe: <mailto:linux-scsi+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-scsi+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-scsi+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Date: Fri, 01 Jan 2027 06:11:31 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] scsi: iscsi_tcp: false comment and obsolete fix in
  iscsi_sw_sk_state_check()
--

commit 8df7f9d6372db999d0e3c22a4dc4bd0e0863d058
Author: Ginger Li <ginger.jzllee@gmail.com>

scsi: iscsi_tcp: Do not use sk_user_data in the receive work

This commit passes conn directly into iscsi_sw_sk_state_check() instead of
reading sk->sk_user_data, and updates its kernel-doc comment.

> diff --git a/drivers/scsi/iscsi_tcp.c b/drivers/scsi/iscsi_tcp.c
> index e1fc7b5739db3..93fa18fa34154 100644
> --- a/drivers/scsi/iscsi_tcp.c
> +++ b/drivers/scsi/iscsi_tcp.c
> @@ -104,18 +104,19 @@ static int iscsi_sw_tcp_recv(read_descriptor_t *rd_=
desc, struct sk_buff *skb,
> =20
>  /**
>   * iscsi_sw_sk_state_check - check socket state
> + * @conn: iscsi connection of the socket
>   * @sk: socket
>   *
>   * If the socket is in CLOSE or CLOSE_WAIT we should
>   * not close the connection if there is still some
>   * data pending.
>   *
> - * Must be called with sk_callback_lock.
> + * The receive work does not hold sk_callback_lock, so sk_user_data must
> + * not be used here.
>   */

[Severity: Low]
Is this comment accurate after commit 313b2381e927 ("scsi: iscsi_tcp: Take
sk_callback_lock in the recv work")?

iscsi_sw_tcp_recv_data_work() already holds sk_callback_lock via
read_lock_bh() and checks sk->sk_user_data before calling
iscsi_sw_tcp_recv_data().  Every caller of iscsi_sw_sk_state_check() holds
sk_callback_lock, so the race in the commit message is already fixed.

The new comment contradicts iscsi_sw_tcp_recv_data_work() and removes the
documented sk_callback_lock requirement.  If passing conn directly is still
wanted as a cleanup, the comment should keep the sk_callback_lock rule, the
commit message should be rewritten, and the Fixes: tag should be dropped.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20270101060401.1180=
015-1-ginger.jzllee@gmail.com?part=3D1
