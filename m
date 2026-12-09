Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 613DE606A32D
	for <linuxppc-dev@archiver.kernel.org>; Wed,  9 Dec 2026 12:38:54 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=SBe9e8/5
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jkwPS4M1pz2ySC;
	Wed, 09 Dec 2026 23:38:52 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=none smtp.remote-ip=172.234.252.31
ARC-Seal: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1796819932;
	cv=none; b=Sl9mDJwQXrtBk3xapGyPDgNrviM53Xj39224+QDbHTOsAVpX5F3zD857+OtXkn9xMOMccvY6cNR6NDqJNYt2CU75fG601D92l6PoJXvCFRzFa1fYElRO5sEKynFqA0QsUq6ZylCHSJMHzrfHIpCcK3P6GvRDq8DxGYFnw2wwZPlyqVvZH5aVyh0TLnRpsBQP/MC5sRkV0zdpkwPCz/wM44fab7rlPZEe3CjMw25EX4YMLPhT9O+FfZP9QdRIw7DmDNhTldcfiELCgUTwovIoIGXjWa8+TXsvEf89A8NMmPwFiXv7c/n0/rEUG9j30uiuPZVQ8YP2M9iGOmZpufp2iQ==
ARC-Message-Signature: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1796819932; c=relaxed/relaxed;
	bh=n8pzPsppcisDp0WsJUqgbQVyHJWdeQtH0T4b/czjVKs=;
	h=From:To:Cc:In-Reply-To:References:Subject:Message-Id:Date:
	 MIME-Version:Content-Type; b=LsHbNFMjKVZ8iV6IX+BOiLAo4fkZTwRjZUwx+uK3yClgKqXwgHilOXhKPQ0t2E3wXTUM2JCqVJHHuzmv/TAyZXWJfpEPFKXPafWHlsOxtLuZD7TzFzn7Wo5rwmHHsN0DtDRSKSA5d78yiYAd2YFHHTCQaZlxOFmdKr1loupUhOfEkgLqwEg5KcRDYwSBIdnHirXqJW0kTjZjWM7LQ4ta24NkJiFZHZA2DVLnMIuJhs0WIwZH5LuIB5mWxOhIWZa33RN4aJ66f0x/aIBrDIsTGrC2vfWQeCerRHmPJl9TR3G5B4Fc64fAw3IxKBVLcaP2x/lRqj1NvenYc4XdTZejjQ==
ARC-Authentication-Results: i=1; lists.ozlabs.org; dmarc=pass (p=quarantine dis=none) header.from=kernel.org; dkim=pass (2048-bit key; unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=SBe9e8/5; dkim-atps=neutral; spf=pass (client-ip=172.234.252.31; helo=sea.source.kernel.org; envelope-from=srs0=rilc=j4=oss.qualcomm.com=manivannan.sadhasivam@kernel.org; receiver=lists.ozlabs.org) smtp.mailfrom=kernel.org
Authentication-Results: lists.ozlabs.org; dmarc=pass (p=quarantine dis=none) header.from=kernel.org
Authentication-Results: lists.ozlabs.org;
	dkim=pass (2048-bit key; unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=SBe9e8/5;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=kernel.org (client-ip=172.234.252.31; helo=sea.source.kernel.org; envelope-from=srs0=rilc=j4=oss.qualcomm.com=manivannan.sadhasivam@kernel.org; receiver=lists.ozlabs.org)
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jkwPR4s5Fz2y2T
	for <linuxppc-dev@lists.ozlabs.org>; Wed, 09 Dec 2026 23:38:51 +1100 (AEDT)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 421E4414FB;
	Wed,  9 Dec 2026 12:38:49 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 9343E1F00936;
	Wed,  9 Dec 2026 12:38:46 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796819929;
	bh=n8pzPsppcisDp0WsJUqgbQVyHJWdeQtH0T4b/czjVKs=;
	h=From:To:Cc:In-Reply-To:References:Subject:Date;
	b=SBe9e8/5xSnfSgPKG+PY08ybtvzlUfLPWE2HLpLOS/Q7fL/LYukcqtoUV7XVC9hn5
	 dYDY/SnhiNAtpDH80f3KXussM8BmtnZffHNCzbMMXLOo1T/IpEWM+XV3qpU0IM+nvm
	 DnbFMZvlAMB+X4WL8ZD+bmFiwFk5+0gRvR1dsE0Q38H6uQKnIyPmJdzmpikm11KZdY
	 Xo728B50/biQv82XCyEqsqiqwf0yMZpQbEXrS0MEOpe4fHdPvjoooZfRPrzY1vGPiK
	 4NaWdqIAczIlq3ofIexLQx9eMtpPREytxKWhgvTJ56XQaiwFNdhg2yudwq3yH3/Rh8
	 SWKXe5tT83R3Q==
From: Manivannan Sadhasivam <mani@kernel.org>
To: Bjorn Helgaas <bhelgaas@google.com>, 
 Shawn Lin <shawn.lin@rock-chips.com>
Cc: linux-pci@vger.kernel.org, imx@lists.linux.dev, 
 linuxppc-dev@lists.ozlabs.org, linux-rockchip@lists.infradead.org, 
 linux-arm-msm@vger.kernel.org
In-Reply-To: <20261111041821.2259326-1-shawn.lin@rock-chips.com>
References: <20261111041821.2259326-1-shawn.lin@rock-chips.com>
Subject: Re: [PATCH] PCI: dwc: Check the pme_turn_off callback return value
Message-Id: <179681992606.611958.15987397570051520202.b4-ty@b4>
Date: Wed, 09 Dec 2026 18:08:46 +0530
X-Mailing-List: linuxppc-dev@lists.ozlabs.org
List-Id: <linuxppc-dev.lists.ozlabs.org>
List-Help: <mailto:linuxppc-dev+help@lists.ozlabs.org>
List-Owner: <mailto:linuxppc-dev+owner@lists.ozlabs.org>
List-Post: <mailto:linuxppc-dev@lists.ozlabs.org>
List-Archive: <https://lore.kernel.org/linuxppc-dev/>,
  <https://lists.ozlabs.org/pipermail/linuxppc-dev/>
List-Subscribe: <mailto:linuxppc-dev+subscribe@lists.ozlabs.org>,
  <mailto:linuxppc-dev+subscribe-digest@lists.ozlabs.org>,
  <mailto:linuxppc-dev+subscribe-nomail@lists.ozlabs.org>
Precedence: list
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
X-Mailer: b4 0.16.0
X-Spam-Status: No, score=-9.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1


On Wed, 11 Nov 2026 12:18:21 +0800, Shawn Lin wrote:
> dw_pcie_suspend_noirq() invokes the optional host ->pme_turn_off()
> callback but ignores its result, so a platform that fails to send
> PME_Turn_Off still has the link brought down as if the handshake had
> completed.
> 
> Turn the callback into an int returning function and propagate its
> error from dw_pcie_suspend_noirq(), matching how the generic
> dw_pcie_pme_turn_off() path is already handled.
> 
> [...]

Applied, thanks!

[1/1] PCI: dwc: Check the pme_turn_off callback return value
      commit: e0d1e235988722c8293c249eec800df5b23d803b

Best regards,
-- 
மணிவண்ணன் சதாசிவம்



