Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E5FD7606A31A
	for <linuxppc-dev@archiver.kernel.org>; Thu, 24 Dec 2026 13:02:50 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=LdYeIQde
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jw8D85BGTz2ySm;
	Fri, 25 Dec 2026 00:02:48 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=none smtp.remote-ip="2001:41d0:1004:224b::23"
ARC-Seal: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1798098016;
	cv=none; b=k5nXq4odU+WlziXnxZzs4SldzQPKx/0GM76mPCrUsrFDRdQ5sfoUP4fJc0airrKDtZyU57qK//XHApVuoQphkzM8QXqPB/Q7n88IZGN1iCOhC0gO2EwhhVn372xtGX0DOJmDnarAPL4iBvkB+jliZFpmGgz777TDBIkWCsRRxbduxc03EkhxGQ4kuxZFoGZlWruPxwp43lVJJDWH8bSfdaGFrBsESnIEJq2D3cd5p7SbvthTjOnkzrLz+J8U2vHulxMrbbR5/XvtPdEkImDu9JFPxCF91rinoq7IY62n2ONqxyeI6tcrtyjYQ76w1QFIsNEjaHuwGXiHnmHDZgypvg==
ARC-Message-Signature: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1798098016; c=relaxed/relaxed;
	bh=aYPtH1I/T8xHMBPQjA0VNHEnD7e71wVnmJfNGO93+pM=;
	h=Message-ID:Date:MIME-Version:Subject:To:Cc:References:From:
	 In-Reply-To:Content-Type; b=aYmhHofQXZ/rGN8dKzvjNgWPdwj3dJBt2AZJLXtshsuGc1PZNOIp3UBdHq4lhbN1OOAFVruPjjuBaJyUWH2F1ML5sQpjLfOeuQnIXBAe3iaGoUMDWcwlzckdmeyZzFG2fePsbv7BAJCqocIjG2kQ3aaqxOtFurHL5/UIan3+UlqvbcT1jw97HyOS3SQexRG+r9ndrSL6OCkMimIzDARJ0UhVF2DQVKFfjBfMJkOplywPcrqSp3irImNBACtHmRbvJ9Fo3iJU8TrMVqFhfrzfixwvhXk9FIvwP+1f2CnhQTTK2JGFhpMgMhgnR3b8FlFpxA8bGWB0eaTEQhdg9Dp5Qg==
ARC-Authentication-Results: i=1; lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=linux.dev; dkim=pass (1024-bit key; unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=LdYeIQde; dkim-atps=neutral; spf=pass (client-ip=2001:41d0:1004:224b::23; helo=out-35.mta0.migadu.com; envelope-from=xuanqiang.luo@linux.dev; receiver=lists.ozlabs.org) smtp.mailfrom=linux.dev
Authentication-Results: lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: lists.ozlabs.org;
	dkim=pass (1024-bit key; unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=LdYeIQde;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=linux.dev (client-ip=2001:41d0:1004:224b::23; helo=out-35.mta0.migadu.com; envelope-from=xuanqiang.luo@linux.dev; receiver=lists.ozlabs.org)
X-Greylist: delayed 405 seconds by postgrey-1.37 at boromir; Thu, 24 Dec 2026 18:40:12 AEDT
Received: from out-35.mta0.migadu.com (out-35.mta0.migadu.com [IPv6:2001:41d0:1004:224b::23])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange secp384r1 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jw13w5Wm5z2ybK
	for <linuxppc-dev@lists.ozlabs.org>; Thu, 24 Dec 2026 18:40:10 +1100 (AEDT)
X-Envelope-To: linuxppc-dev@lists.ozlabs.org
DKIM-Signature: a=rsa-sha256; bh=Tx3gn/9+FeiRmXiyLZaejwbBDHKeawvtsNJuzBTrluA=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1798097988; v=1; x=1798702788;
 b=LdYeIQdeh2OU2mbQslwDQl5HIVREIfVmZOIuuYga93DPqSYjeI45CSsp93in3yjXC+OXc8GB
 qHVgI+p44q/znUFzRYTHQEZ163/7/G1q+HFqrTXTcPna9XHMXY3XNsE9uL11e3f/0DdxvHRPzer
 z2PxYe17Z3wPvbXNlG+BX5dc=
X-Envelope-To: linuxppc-dev@lists.ozlabs.org
Received: by smtp.migadu.com with ESMTPS id 2a96fb4c525148bd;
	Thu, 24 Dec 2026 07:33:02 +0000
X-Mizu-Trace-ID: 2a96fb4c525148bd
X-Migadu-Flow: FLOW_OUT
Message-ID: <898775eb-0e4f-40e4-b7db-50d79963db13@linux.dev>
Date: Thu, 24 Dec 2026 16:32:52 +0900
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
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH net] net: kunit: align build_skb() sizes in
 gso_test_func()
To: Eric Biggers <ebiggers@kernel.org>
Cc: Simon Horman <horms@kernel.org>, Josef Bacik <josef@bacik.io>,
 linuxppc-dev@lists.ozlabs.org, netdev@vger.kernel.org,
 Eric Dumazet <edumazet@kernel.org>, Jakub Kicinski <kuba@kernel.org>,
 Paolo Abeni <pabeni@redhat.com>, Willem de Bruijn <willemb@google.com>,
 "David S . Miller" <davem@davemloft.net>
References: <20261224030047.407161-1-ebiggers@kernel.org>
From: Xuanqiang Luo <xuanqiang.luo@linux.dev>
In-Reply-To: <20261224030047.407161-1-ebiggers@kernel.org>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Spam-Status: No, score=-12.5 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,
	USER_AGENT_SANE_1 autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 2026/12/24 at 12:00 Eric Biggers wrote:
> gso_test_func() passes misaligned frag_size values to build_skb(), which
> places the skb_shared_info at a misaligned address.  This causes a crash
> in frag_list_non_uniform_sg on ppc64le due to a misaligned access fault
> when executing atomic_inc(&skb_shinfo(skb)->dataref).
> 
> Fix this by using SKB_HEAD_ALIGN() to compute the aligned frag_size
> needed for the data and struct skb_shared_info.
> 
> The two misaligned build_skb() calls were introduced by
> commit b3098d32ed6e ("net: add skb_segment kunit test") and
> commit 4688ecb1385f ("net: expand skb_segment unit test with frag_list
> coverage").  The crash was later exposed by
> commit 7d02a2b23764 ("net: test the skb layouts skb_segment() refuses").
> 
> Fixes: b3098d32ed6e ("net: add skb_segment kunit test")
> Fixes: 4688ecb1385f ("net: expand skb_segment unit test with frag_list coverage")
> Signed-off-by: Eric Biggers <ebiggers@kernel.org>
Reviewed-by: Xuanqiang Luo <luoxuanqiang@kylinos.cn>

Thanks!
Xuanqiang

