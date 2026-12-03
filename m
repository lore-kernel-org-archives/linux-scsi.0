Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796267059;
	b=0OjbxLeTGltyoFF/GzFhhPklZF0eBpngQCjRlyH4+H/3VQ8eSkuX14d9C91/zHjZfYdt
	 AGUbCG3xbGTLU1j62ueQbRf5dRGl+sUQlEEvYWpx8uNI4+zbRS//E+GxZJmFhvDDMFp8f
	 DQPUuVfFsP31IJn2p+ldp99bXalHiCVoOIqagyxaBHMJ2Ew+BKAumNuif7K3mwFLzArkq
	 IGUcKvs3UbUWRkFSuwUVkXHIulvK2lzxL7BQ7WGG4fgh/geRdz1OO5NlMbzoQ8lPXd0mx
	 fMDeJxR1AzrRg5uj0laiWbdG1CfKpviwQxwpg3Tm8h+erysFyM/FQASdQHM5oj7LLnQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796267059;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=51X5hRAwPqqRA5ijSLs6sJ/UMR8oNEcuzP0nA5FwvJI=;
	b=NnWY+WaANiMX2HqkqjnLB9RMcdmn8/FLnv73ktgq+f1OMrycVIHrPlDAr9daLsKQcdji
	 C7Q/WXtYWmOqQsGkv9rd6pa56QsN50m2ttUn/9o5j0pit3ZQOJ2x3B5zFWqGb+teYY1+Y
	 j6rJwPCj0PDnkS4EEunaiIJEwzW0iPJjFGj9+QYEWPNJeYASqyNHSFJV9kYUI+9zoVM0f
	 8CTbZtHRLMv9zt/SL8IQ0ulRGsetweZXGv1YjRYEkKgUrYTyL4cKEUEBlfWoIRzE8falG
	 JAe+zU6YqtgsG6H2pw9yNx1EdNx+xh0eqj1LCEdTVuCAFCPHpMsorx8jU5z5DVa3ceQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=E5ZoT0Pj;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DE7F6606A693;
	Thu,  3 Dec 2026 03:04:19 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=E5ZoT0Pj
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 538FB1F00893;
	Thu,  3 Dec 2026 03:04:18 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796267059;
	bh=51X5hRAwPqqRA5ijSLs6sJ/UMR8oNEcuzP0nA5FwvJI=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=E5ZoT0PjPLlDcICflcFgVbIYUlqszjiOD8oMQUAR/zha9b3sazGZsX8OpUaMt4Yuf
	 yovUJP33YZtosUQXtaSqt8SwRNa67TIKwB36j5OBMWW+vt+9UMN7+/mDWEcpJnB6en
	 yI9J2vaDJcpNEF5hl7KbxUQl6KcIW0S6/+jcKWDKCN0k2TbyNJzfUuCnmCpHcLrggq
	 qitBxQn9scoCzwv9JO0kipYuWq/rIThL3jsqdMPW6JBYqX39Eqaz3BPZJGmoRA5Uaw
	 m5KuH2JdOMqudwZsO+p5GDvfSIAhnwPkvmIVPI3s9bEokPkiD0LQlrw87qmjwHJDe9
	 oFomiAGheeepg==
From: Bjorn Andersson <andersson@kernel.org>
To: Abel Vesa <abelvesa@kernel.org>,
	Herbert Xu <herbert@gondor.apana.org.au>,
	"David S. Miller" <davem@davemloft.net>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Manivannan Sadhasivam <mani@kernel.org>,
	Alim Akhtar <alim.akhtar@samsung.com>,
	Bart Van Assche <bvanassche@acm.org>,
	Bean Huo <beanhuo@micron.com>,
	Stanley Jhu <stanleyjhu@google.com>,
	Andy Gross <agross@kernel.org>,
	Konrad Dybcio <konradybcio@kernel.org>,
	Andrew Gigena <mail@andrewgigena.dev>
Cc: linux-arm-msm@vger.kernel.org,
	linux-crypto@vger.kernel.org,
	devicetree@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	linux-scsi@vger.kernel.org,
	Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
Subject: Re: (subset) [PATCH v4 0/3] arm64: dts: qcom: sm8150: Add standalone ICE node for UFS
Date: Wed,  2 Dec 2026 21:03:46 -0600
Message-ID: <179626702968.392760.18408710931632808461.b4-ty@b4>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261111-sm8150-ice-rfc-v4-0-0311eac35609@andrewgigena.dev>
References: <20261111-sm8150-ice-rfc-v4-0-0311eac35609@andrewgigena.dev>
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


On Wed, 11 Nov 2026 17:53:20 +0000, Andrew Gigena wrote:
> This series adds standalone ICE support to SM8150 (Snapdragon 855),
> matching newer Qualcomm platforms.
> 
> Patch 1 documents the sm8150 ICE compatible.
> Patch 2 moves sm8150-ufshc to the standalone-ICE UFS binding.
> Patch 3 converts the UFS node to use a dedicated ICE node.
> 
> [...]

Applied, thanks!

[3/3] arm64: dts: qcom: sm8150: use standalone ICE for UFS
      commit: 0f4c79d8042b659986784c4a5e9fe7a2352cdb41

Best regards,
-- 
Bjorn Andersson <andersson@kernel.org>
