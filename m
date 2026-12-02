Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.167.47
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796211467;
	b=lZ3PiKn0hqVDPSvXlhD5jwUjBCfbirNEPh5e2CAbLkq+QW6lR+5J4Z0vx5NNcotGHg3S
	 4IF64Pc1ySYN85y7XMi9IZxoV7TIPmrljesG1NdnENLk8o2jp5u281JJtKufYhPPmDWCY
	 kDToCNhmdlfXN13o4WOMJpxpWnPFZLaZ4EujpoxOaOLhxgB8fYWgsajzGn1V/8qsGV744
	 d/e5+t4l8fQuC0y4KsFArn3ej6xsEI29dSL7Of57QIFFXWq4LleVuuHtTI+3ksDDInkw9
	 xMJlMmynLNnqeJEn1L5zF3iUbWBOjTiH0ZKqwL5SK1B/dVNZCrRx6v45819H6FcyNxw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796211467;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:MIME-Version:
	 In-Reply-To:References:From:Date:X-Gm-Features:Message-ID:Subject:To:
	 Cc:Content-Type:Content-Transfer-Encoding;
	bh=/+qt4TQuRk5mNNWePNiK6MwGTDdTkYsH2Hn11cyRK/8=;
	b=Zq48wzIm2HDQpl4QgR3w+dtWUv99jOqNjMUXNZ5LExAmyBzkhHwrBDFrWk5xhq+ctcqO
	 7bIZAhIbYNcVU5mF+Hp11i0gZT7PCgWW8VqA0XKSYMBNcwqToFFvMuB3mUQHgtl6m+pFx
	 z8Yi3M/FD8J02R94njJ12j1ZVdZzvznQhLN9K5SFOjXo2lHdvJJoVz5DUs6F6x3KHoDa/
	 0Lim3kF8n4StfjJb3t7Cn5iXtezDhiKo+mmTg3zXiebv8Q+/JmSY5jmeemWEt9envx6OL
	 dpzKgl9n+K8x5NS/Oj2PhHBSf4CoWOvU1c+nPM+cvBfhV8HBoQFm4/2JWTIveGcAznQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=txGO8ybc;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.167.47
Received: from mail-lf1-f47.google.com (mail-lf1-f47.google.com [209.85.167.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 962EF606A323
	for <linux-scsi@vger.kernel.org>; Wed,  2 Dec 2026 11:37:46 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 962EF606A323
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=txGO8ybc
Received: by mail-lf1-f47.google.com with SMTP id 2adb3069b0e04-5c1a947b4adso11240805e87.2
        for <linux-scsi@vger.kernel.org>; Wed, 02 Dec 2026 03:37:46 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796211465; cv=none;
        d=google.com; s=arc-20260327;
        b=n4QblIMZWenl6RJXZszX6bBVtzYo21huJ8feUZDBbxC0FCvOAub/begJalWPk1J/Jr
         2eDXWcsKHXRcJ3+sD79vpUc96fPjncxQfuE0pQ59QePmORM5ziBeENN86fXEdpMRnBDI
         PbdMgmhsQmxg9u3O2lNWKzaPH1S8SN1kcNRC17yib9hPQwim7p8aqFAGX7H8pjgjs3NP
         /UY3+i1T05n65ae1F7+39+Z3QijqJPHqD/cZL/y4SDaF3CRwJe9XA94iHsc+GAXEDTDO
         mKYyz4ACZC7hQ0KEAPNw3EfJ/hcvb8feRxWJbY9+rg8xDL8MNmEHGdS2kXCWL3Pf0TRo
         dGaQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :references:in-reply-to:mime-version:dkim-signature;
        bh=/+qt4TQuRk5mNNWePNiK6MwGTDdTkYsH2Hn11cyRK/8=;
        fh=Ie4Y0NmEhs5xtFRkSjDz8b+3SFLWlIPUUgca5oyWkEA=;
        b=F9UjuHXd+lA3TXdWwcaEzqkmD9bNFcQGkUVTZf8ZKfO1kkzgn8ly0TgLIydoF/7Vnq
         OkjT2cziatGDapHT3Gq+LJfdHR9nu45w3hcfU2EwA47iWFNfja99YtF0mb/bk2k+CYAR
         YoGeU5X/5BHD7xAYzjaTXbEH8AMI8QNLmJPCWucn20PAXtYUotTIjca058YrAq2rjGvw
         qj6cGMKbJqJbnbXAQrGuR4wrLGXSycnvlzTcj/sdd3n2YTvycSPl+brqrIaRTr4aDbhI
         Lsol/TlmK+d0x+oW942v2FF2LQDle0ysqLuZfUJTlZs/731isG+GtzW1zMjcuuNQ9sWo
         iBow==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796211465; x=1796816265; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:references:in-reply-to:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=/+qt4TQuRk5mNNWePNiK6MwGTDdTkYsH2Hn11cyRK/8=;
        b=txGO8ybcE7hnv/ClFOqU6aBSab7NKHZNtkVKfrBibCelQWTIxPsnAGBhMaWkszaxN7
         +6n/Afm87UPrc17XnJJT8a2iokKVbjRlGO7d9FrIvuN3yjpyC2akQ4k2iBiNUijVTAxl
         zKHkiTzgn+Ahg2BHnKuz0ZRD4G6790uE2wSvsP0er+EXhlrYoId6oNSd1m3ygXCENYj9
         q+ls5RSztvt2IA9/rJfqjzqrMxdAc+RV4wooXtXh9zJ6eXmTMcMTUsqaw6rW7fOIi1Tg
         SpHh9AuSfTSrQ9kOMCZ28YZyvQ2QWQicK7BwH2nUDi4J3Nam+9dgvz8hpc2mGE50Xb3E
         7yHw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796211465; x=1796816265;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:references:in-reply-to:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=/+qt4TQuRk5mNNWePNiK6MwGTDdTkYsH2Hn11cyRK/8=;
        b=VD5FKiH/uuxgy9EJtk9siAh8TPW22GP9hLhS3N+NouWPNx13ibk68FvcZgoB73x7ML
         V1/YcDae6HDJNmGEHBus/486QoVTJ8b2Z5QAFyOkMTRQwcQsbhRcqMieDJn/SYbZnDEd
         VGesC1UVAeblf8zKrnGfKZeZfYPZh4UgHqVZgStUYUHKm9gQJxZD9xdtIJos1sZhTpk6
         HxD2yvpiBCzyFUjla/GfoA2WpOHkJJqYmYwKjTZWh+1Vq/HqDY0/z7JcNI5fvSciAXHZ
         05kkTePp+CgwpodRG9RfvJhnmZBASzNOxB6PwsGq3ZEr6yRtAJHc+LpP4EA0jgOxrS9f
         FjYg==
X-Gm-Message-State: APuU4Z8RePRT5Vrq0wvTT+1I9tElif7l9hhLa+D8WjVEBA4rD3ZEfblt
	RJ27OZ3RRIT+6zj3yTDX8IyyJLnshENzvAzzhaVvF2em6/A1MjXFzOl9JotATeTxnWxgaOC4gBX
	ZZ66eBd2eteHEF6bOK46getCmy8Pc8HrFfmU9
X-Gm-Gg: AZFdTZfi/zh1PCgRLetup8HSHZwHfMBtlTIYEzSc1BggEgI3JYSK6zmduwldnM5aUMR
	njkOeqVSKfwlSsylpJQsS6SF1KaGmDtI98muObc59A0k8x6lMcWEYe45Lb26R1WIX41cqpvHSsO
	wzyRHlEqF74i0EhP6kO79m99G7XAIKXBClwK+eu9ieqRclfzZRWkWd5C6croO3GDNsNbpsMFYHS
	eE64pHV7YBAJSFHolk3jIneqwdqYFRK27tbuO8CQAgQgbFySqIu9N5vhUwcLGr3AHm0ngkN6K/J
	pNZzUCG3pXhgzrC/aD5VZgwW1tbn7M0dVv7RPmVHkjkSQ4iom1AuRgdzHO3nyjFxIhgsQtbeCOx
	GtilKG2oquLQuJGJaHLXDv8beCamKUB99ip7Mcipgp8S+kzGMnuWJf1sK0tQuGmiO7K4Cxntlhv
	HM+pVdqI4r5POR1OCJ866WFAjMS4Hb2Lq66S6t667qzsTwXcnQ3rKpIopRPHtAYw/vwWxBmAROC
	0IK1NGgl9e6aOIy6aLW5C64qjBWH5iJaRRKiVGDVDSkMdHFzcQDPgFPLwpoIWzF6J4WKAA3FQCi
	G8cbT3S4
X-Received: by 2002:a05:6512:318d:b0:5c1:4e30:7632 with SMTP id
 2adb3069b0e04-5c1bc864f53mr12210988e87.26.1796211465135; Wed, 02 Dec 2026
 03:37:45 -0800 (PST)
Received: from 77377267392 named unknown by gmailapi.google.com with HTTPREST;
 Wed, 2 Dec 2026 06:37:44 -0500
X-Mailing-List: linux-scsi@vger.kernel.org
List-Id: <linux-scsi.vger.kernel.org>
List-Post: <mailto:linux-scsi@vger.kernel.org>
List-Help: <mailto:linux-scsi+help@vger.kernel.org>
List-Subscribe: <mailto:linux-scsi+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-scsi+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-scsi+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
In-Reply-To: <sashiko-outbox-215433@kernel.org>
References: <cover.1794739041.git.danjwade95@gmail.com> <35c3a401f78f153f5f36cec7072c83da11902664.1794739041.git.danjwade95@gmail.com>
 <sashiko-outbox-215433@kernel.org>
From: Daniel Wade <danjwade95@gmail.com>
Date: Wed, 2 Dec 2026 06:37:44 -0500
X-Gm-Features: Aa3M54pse25CwexZGUQPQdMQ_mmvVdDgv3ieOAo94VFpNyjbQCRThgf6W3cdvUk
Message-ID: <CAMn7ay9TYHNhxOoGHSYS5dJwXiMZ7zhgx10g+ozv+Ocff2neJg@mail.gmail.com>
Subject: Re: [PATCH v2 2/3] scsi: target: iscsi: don't attach a connection to
 a closing session
To: sashiko-reviews@lists.linux.dev
Cc: linux-scsi@vger.kernel.org, target-devel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Ended up checking this. Both leak the session. I was wrong about the
timer, it doesn't re-arm in this case.

On Sun, 15 Nov 2026 10:59:24 +0000, sashiko-bot@kernel.org wrote:
> Thank you for your contribution! Sashiko AI review found 1 potential
> issue to consider:
> - [Medium] scsi: target: iscsi: session leak when login fails on
>   ISCSI_TF_EXPIRED
> --
>
> commit 2ec69a848adc6f1dace5f53e352fe2730d42d6f2
> Author: Daniel Wade <danjwade95@gmail.com>
>
> scsi: target: iscsi: don't attach a connection to a closing session
>
> This commit prevents a non-leading iSCSI login from attaching a connectio=
n
> to a session that began closing while the login was negotiating.
>
> > diff --git a/drivers/target/iscsi/iscsi_target_login.c b/drivers/target=
/iscsi/iscsi_target_login.c
> > index f4df551817116..556ae5d2d501b 100644
> > --- a/drivers/target/iscsi/iscsi_target_login.c
> > +++ b/drivers/target/iscsi/iscsi_target_login.c
>
> [ ... ]
>
> > @@ -689,7 +713,28 @@ void iscsi_post_login_handler(
> >  		iscsi_release_param_list(conn->param_list);
> >  		conn->param_list =3D NULL;
> >
> > +		spin_lock_bh(&se_tpg->session_lock);
> >  		spin_lock_bh(&sess->conn_lock);
> > +		/*
> > +		 * iscsi_login_non_zero_tsih_s2() sampled these before the
> > +		 * negotiation and never looked again.  Re-test all of them under
> > +		 * the lock that serialises against the ->nconn test in
> > +		 * iscsit_close_connection(), and before this connection reaches
> > +		 * sess_conn_list or TARG_CONN_STATE_LOGGED_IN.
> > +		 */
> > +		if (atomic_read(&sess->session_close) ||
> > +		    atomic_read(&sess->session_fall_back_to_erl0) ||
> > +		    atomic_read(&sess->session_logout) ||
> > +		    (sess->time2retain_timer_flags & ISCSI_TF_EXPIRED)) {
> > +			spin_unlock_bh(&sess->conn_lock);
> > +			spin_unlock_bh(&se_tpg->session_lock);
> > +			pr_err("iSCSI session is closing, failing login on CID: %u\n",
> > +			       conn->cid);
> > +			iscsi_post_login_fail_conn(conn);
> > +			/* Last access to @sess: this lets close_session() free it. */
> > +			iscsit_dec_session_usage_count(sess);
> > +			return;
> > +		}
>
> [Severity: Medium]
> Does this leak sess when the login is refused because ISCSI_TF_EXPIRED is
> set?
>
> When the Time2Retain timer expires while the negotiating login holds
> sess->session_usage_count, iscsit_handle_time2retain_timeout() sets
> ISCSI_TF_EXPIRED without clearing ISCSI_TF_RUNNING and calls
> iscsit_close_session(sess, false) in timer context.  Because can_sleep is
> false, iscsit_check_session_usage_count() does not wait for the login to
> drop its reference:
>
> drivers/target/iscsi/iscsi_target.c:iscsit_close_session() {
>     ...
> 	if (iscsit_check_session_usage_count(sess, can_sleep)) {
> 		atomic_set(&sess->session_logout, 0);
> 		iscsit_start_time2retain_handler(sess);
> 		return 0;
> 	}
>     ...
> }
>
> iscsit_start_time2retain_handler() then returns early without re-arming
> the timer because ISCSI_TF_RUNNING is still set
> (iscsit_stop_time2retain_timer() bails out when ISCSI_TF_EXPIRED is set),
> and sess->session_reinstatement also remains set.  When
> iscsi_post_login_handler() later sees ISCSI_TF_EXPIRED and drops
> sess->session_usage_count, iscsit_close_session() has already returned an=
d
> nothing ever closes or frees sess.
>
> --
> Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/cover.1794739041.=
git.danjwade95@gmail.com?part=3D2
