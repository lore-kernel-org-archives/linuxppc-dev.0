Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 09DE0606A32D
	for <linuxppc-dev@archiver.kernel.org>; Fri, 18 Dec 2026 17:42:40 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=bMYgzpdh
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jrZjp4Vk5z3bs2;
	Sat, 19 Dec 2026 04:42:38 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=none smtp.remote-ip=172.234.252.31
ARC-Seal: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1797615758;
	cv=none; b=hSXPELq11Mc84VABSzuL8J+iO6ZnY1pocJ8B6JJHN9ozF05lgTVS02nalEWYHsddRjPoHIgKtcR23rTfVYWC5vXylyUZEWlLcThiwkDPEmhbNqM9aXSYRAImBzNvt9TGNQkCkx5jpqZOaKCO4mKSGjjfCGflBpddYw5B9A8rIcQI1EW/fGskOJ2eYzGz6No5GO06gE7/9Ya9suxP69+MegvE+GebDy9grKMC5LhroCa5kDv/rMrTTvsuTXTIj/1HXwzsJJiFFa5AHM2iiZPXI8oEf1FuAb2xHg0SeaG07lTiEdLW7eYB8+OPOCgQmrzLg56ohmfSw1F6O35Uj3zAdQ==
ARC-Message-Signature: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1797615758; c=relaxed/relaxed;
	bh=yWO/pOjq68dlPyPLCkSb1QGbEuLglCYuM0tKPz/jhLc=;
	h=Date:From:To:Cc:Subject:Message-ID:In-Reply-To:References:
	 MIME-Version:Content-Type; b=khZsNvVEXWQTV+OJrlivYS017UF+JjDq6DlE0HJ55Zv9EtSHr/UBYfFVAHQM8xrRtgdhTWIehceiS+W1rsEYSZ72TpYQcHO8dNtGl3BJ1S/CaIRpF7cS4Ba3bJs8eEyFFuPftw43DWnLqxbVxsWTth0Kt2FH1mhMbIMiqMAwsBeNkW9XfZhZV/N/69nK8wZqtZDYTn/bqYdEqZmwNQBvZdLoGOcn0LbSsh7GnIhzMc7G5DGqBl8t1nxyteKU1Fv8nwx3iSbb66zrZAfsxmHdXXALc7pOHdE7s0DSf89s4g7TBq9h3hmKJ+k3YF5dKAiMlKJd2iz8d+aFgFTupsKwEg==
ARC-Authentication-Results: i=1; lists.ozlabs.org; dmarc=pass (p=quarantine dis=none) header.from=kernel.org; dkim=pass (2048-bit key; unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=bMYgzpdh; dkim-atps=neutral; spf=pass (client-ip=172.234.252.31; helo=sea.source.kernel.org; envelope-from=kuba@kernel.org; receiver=lists.ozlabs.org) smtp.mailfrom=kernel.org
Authentication-Results: lists.ozlabs.org; dmarc=pass (p=quarantine dis=none) header.from=kernel.org
Authentication-Results: lists.ozlabs.org;
	dkim=pass (2048-bit key; unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=bMYgzpdh;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=kernel.org (client-ip=172.234.252.31; helo=sea.source.kernel.org; envelope-from=kuba@kernel.org; receiver=lists.ozlabs.org)
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jrZjp0wt3z3bX3
	for <linuxppc-dev@lists.ozlabs.org>; Sat, 19 Dec 2026 04:42:38 +1100 (AEDT)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 1284743518;
	Fri, 18 Dec 2026 17:42:36 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 5FF571F000D9;
	Fri, 18 Dec 2026 17:42:35 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797615756;
	bh=yWO/pOjq68dlPyPLCkSb1QGbEuLglCYuM0tKPz/jhLc=;
	h=Date:From:To:Cc:Subject:In-Reply-To:References;
	b=bMYgzpdhLiQtUCWIvdrC45KLsi5oAXsLyu25WliG97q/AaFWYOYuJzUezS/G54E+n
	 cmcJuEWTTBqPZ4rTTak1JVTg0nYzUK4Xzpo9DG+VulhI9xI3EdC+nD9AhcGMksuyVj
	 wqmOARxmU08Zdk0KnxFf+BYmnlDKcY2qPAybAFQI1jPfy9ox2zkJoNos2qBbpZieNo
	 M0afh97pwdk04mgzdV6vrA01NFCAqyzwYf1oF3hZ9cwZiFA5sMNeOJbuR96EN+zeR9
	 a3CZGn5Cv7agiuWg4/gaqOGT5H6uxoD4AlAgC8ggT8tigOzz1fMr72A42Tl2BoPclx
	 nDGh12B0EqL1w==
Date: Fri, 18 Dec 2026 09:42:34 -0800
From: Jakub Kicinski <kuba@kernel.org>
To: Wanhui Fu <fuwh1120@163.com>
Cc: geoff@infradead.org, andrew+netdev@lunn.ch, davem@davemloft.net,
 edumazet@kernel.org, pabeni@redhat.com, maddy@linux.ibm.com,
 mpe@ellerman.id.au, npiggin@gmail.com, chleroy@kernel.org,
 ritesh.list@gmail.com, sshegde@linux.ibm.com, mokuno@sm.sony.co.jp,
 dcbw@redhat.com, jeff@garzik.org, linville@tuxdriver.com,
 netdev@vger.kernel.org, linuxppc-dev@lists.ozlabs.org
Subject: Re: [PATCH net] net: ps3: Unregister Ethernet when wireless probe
 fails
Message-ID: <20261218094234.71b53e64@kernel.org>
In-Reply-To: <20261204164508.2083305-1-fuwh1120@163.com>
References: <20261204164508.2083305-1-fuwh1120@163.com>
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
Content-Type: text/plain; charset=US-ASCII
Content-Transfer-Encoding: 7bit
X-Spam-Status: No, score=-7.0 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Sat,  5 Dec 2026 00:45:08 +0800 Wanhui Fu wrote:
>  	if (result) {
>  		dev_dbg(&dev->core, "%s: WL init failed\n", __func__);
> +		unregister_netdev(netdev);
>  		goto fail_setup_netdev;

Please add to the goto ladder not in place.

