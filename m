Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C32D0606A31D
	for <linuxppc-dev@archiver.kernel.org>; Tue,  8 Dec 2026 02:50:24 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=N3y4zH9i
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jk3Nv3M9Mz2y7W;
	Tue, 08 Dec 2026 13:50:23 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=none smtp.remote-ip="2600:3c04:e001:324:0:1991:8:25"
ARC-Seal: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1796698223;
	cv=none; b=j4QmKhuyjDyxFWFB8mvJpARl7ZxeetPxNYVDg23Ig5XgyvSgMpvl0QyBKmVbbb3YFWdIYxrNhxCYdmq5CyQIoDRDDjdwdrYoxMDqd94P0t9YiuwoBtWQf1V6lPxKllMo8LXe3IOZgTPMAa/OVEy1/vHQluIC9c5HJZvAFuS8opH4fzICScnTGA5k7jTxhpz1jHEqAuVU0fK5Zgo//qmKjlrcP4nOmhhKtxXQfwyzl7Tz5S2jk+T9lPIB/U+zJXSTjomQgy8dgbujxYhBFjHtRe8qa8MqcloMmJkp3TaCKtkq72rPdx/L0B18/j6+DE7XFb6QLo3hj6hfsPXpNn3laQ==
ARC-Message-Signature: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1796698223; c=relaxed/relaxed;
	bh=qS0Q/YuNJZc3Fp9qU6X0/MLkTAer6808nKlgMi+gjzE=;
	h=Content-Type:MIME-Version:Subject:From:Message-Id:Date:References:
	 In-Reply-To:To:Cc; b=ejlZztY62/hsabhAYyw4r4cNQX0d+ddRQWdRLQec32hcu045zBTR6rxYLiQEmhxr4gpyto33BRHvRahZ2VXxfW9jfMMNV0x0V4/A4Z137W3/oRclK6CQ7xZCq2tJFMKYdZlz/2194MTHKbUQ7cpiz6JRRQNggcyaiuXXNJ9s7YHAwbPjz3QzSG9EHIbFGJQEugRT5xsz/Rozq74EMZx5Q/IJSbaQnp+TEpQzY9BBhwAiCaR3SCAUR5tLhMjw8iS4smghKxWrmr3R5rq7IwNqLMkCyVOxoJcOQfK+HkzRKtjDdjeBW5lk1xhOvhwtHrpLoEwJx5V14qw7yXxaT3NKdw==
ARC-Authentication-Results: i=1; lists.ozlabs.org; dmarc=pass (p=quarantine dis=none) header.from=kernel.org; dkim=pass (2048-bit key; unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=N3y4zH9i; dkim-atps=neutral; spf=pass (client-ip=2600:3c04:e001:324:0:1991:8:25; helo=tor.source.kernel.org; envelope-from=patchwork-bot+netdevbpf@kernel.org; receiver=lists.ozlabs.org) smtp.mailfrom=kernel.org
Authentication-Results: lists.ozlabs.org; dmarc=pass (p=quarantine dis=none) header.from=kernel.org
Authentication-Results: lists.ozlabs.org;
	dkim=pass (2048-bit key; unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=N3y4zH9i;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=kernel.org (client-ip=2600:3c04:e001:324:0:1991:8:25; helo=tor.source.kernel.org; envelope-from=patchwork-bot+netdevbpf@kernel.org; receiver=lists.ozlabs.org)
Received: from tor.source.kernel.org (tor.source.kernel.org [IPv6:2600:3c04:e001:324:0:1991:8:25])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jk3Nt332Xz2xqL
	for <linuxppc-dev@lists.ozlabs.org>; Tue, 08 Dec 2026 13:50:22 +1100 (AEDT)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 4D8A062216;
	Tue,  8 Dec 2026 02:50:19 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E7D121F00A1F;
	Tue,  8 Dec 2026 02:50:18 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796698219;
	bh=qS0Q/YuNJZc3Fp9qU6X0/MLkTAer6808nKlgMi+gjzE=;
	h=Subject:From:Date:References:In-Reply-To:To:Cc;
	b=N3y4zH9iLUVjV1cUVhdFuKLAgjpXVHPKw5C9ZSAA5ahPqp33KI/kzu9BE7e4+JYI/
	 U9oanPxE4DKircni3mNiZCtLwWthP78l22jUgfyi0gSAzycHf0MMWpdqjOhaEfIXEX
	 EphgyvWZXkgIZ9xYtNUfghXxF6HDXoav8bKIdhax1EwZqEwkZFF7CIfZR6eoeI2ZUK
	 pb7aLlUhunp0fBNcTFqcBeUSO4+lFFJQEcWAhUyX2KrJyoSQtwR4Pm2egfErsiFUxB
	 0fwJDDgkJKLxuDk9pV+ZLF4fmpmsEL9wAI1svbf7NSuk+2JV3Y9vI8NLJaUn3an+3J
	 pmJD1avBkbNbw==
Received: from [10.30.226.235] (localhost [IPv6:::1])
	by aws-us-west-2-korg-oddjob-rhel9-1.codeaurora.org (Postfix) with ESMTP id D3CE53924A6A;
	Tue,  8 Dec 2026 02:50:18 +0000 (UTC)
Content-Type: text/plain; charset="utf-8"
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
Content-Transfer-Encoding: 8bit
Subject: Re: [PATCH net] net: wan: fsl_ucc_hdlc: Fix resource leak on probe
 failure
From: patchwork-bot+netdevbpf@kernel.org
Message-Id: 
 <179669821743.427128.2872879655372374427.git-patchwork-notify@kernel.org>
Date: Tue, 08 Dec 2026 02:50:17 +0000
References: <20261201075757.3160459-1-fuwh1120@163.com>
In-Reply-To: <20261201075757.3160459-1-fuwh1120@163.com>
To: Wanhui Fu <fuwh1120@163.com>
Cc: qiang.zhao@nxp.com, andrew+netdev@lunn.ch, davem@davemloft.net,
 edumazet@kernel.org, kuba@kernel.org, pabeni@redhat.com,
 netdev@vger.kernel.org, linuxppc-dev@lists.ozlabs.org
X-Spam-Status: No, score=-11.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,SPF_HELO_PASS,SPF_PASS
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hello:

This patch was applied to netdev/net-next.git (main)
by Willem de Bruijn <willemb@google.com>:

On Tue,  1 Dec 2026 15:57:57 +0800 you wrote:
> If alloc_hdlcdev() or register_hdlc_device() fails after
> uhdlc_init() succeeds, ucc_hdlc_probe() fails to free the
> resources acquired by uhdlc_init(), causing a resource leak.
> 
> Fix this by calling uhdlc_memclean() on both error paths.
> 
> Found it by self-developed static analysis tool and compile-
> test passed.
> 
> [...]

Here is the summary with links:
  - [net] net: wan: fsl_ucc_hdlc: Fix resource leak on probe failure
    https://git.kernel.org/netdev/net-next/c/4e8ed5ea898c

You are awesome, thank you!
-- 
Deet-doot-dot, I am a bot.
https://korg.docs.kernel.org/patchwork/pwbot.html



