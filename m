Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9F3E3606A327
	for <linuxppc-dev@archiver.kernel.org>; Wed,  2 Dec 2026 09:57:57 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=MJ+1a3xT
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jfY8z6tfGz2xPb;
	Wed, 02 Dec 2026 20:57:55 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=none smtp.remote-ip="2a00:1450:4864:20::42e"
ARC-Seal: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1796205475;
	cv=none; b=Bzih06LUjoPhyO8qAa9v7hFftNiwJn2NnTxWM24O/hQkQEw3dvIbi1cpmMRsUg4sAg/XuaR9McXlfieKuQkg+KOO81z/iZg9oGUXH1if8p7F0hb8ueiZnHC7VPpUWF7i3qB8LHfwe3J89HxW5OpJ2urNcJpV/PVsSqOnzioqJwHf8Csd35c0EOZnwDr6WWzi3Dpb8IK1Igd9fDnLxyNFXm6YJDs7+jFKyRWnOasnxXZOyWXVl98Qu7FfcKhqC9LBpfgGCZe5TBULab+4EdtX6PdGi0BnL4nms5gHLq8mJRW2aMa0vavREZYmGaW+claUIqvKMBQP3pffBIkzCTfNHQ==
ARC-Message-Signature: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1796205475; c=relaxed/relaxed;
	bh=6VGvhae/fl7pD/HYQcqE25t0PK/Fm/OSuGksc54BM4s=;
	h=Date:From:To:Cc:Subject:Message-ID:In-Reply-To:References:
	 MIME-Version:Content-Type; b=FieEN4xEeJv6sIqrb7ZIqUBml/ApDauT6qrq95pIDOQtbBAoKIdcEdxn2zP7qw3jXEfp9S46A/AJDLNzrxkIqdjpePWmSquA6PgRVM4pqr7xUU3SP9UxWSTdQFoUcg5sveKE9WwvobhVj2N9yGiyH2wHPCkJsytOa4yYdHxLEu1w/0zmcHNGG6uS6XYixLHI7EBkM3K2Btf5LHel7+e2NakWMAOM3/ZofHmyt1IgNG0qMvR6WB4bDGNyuKAau5U7+10xrj21jyqXemEinWlVG57yEPMJVtR8xqSZiF8q54AX9K1K6IAK1DiCAcaKRQIWbt2eRiBHs8ge/M04ehfEgQ==
ARC-Authentication-Results: i=1; lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=gmail.com; dkim=pass (2048-bit key; unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=MJ+1a3xT; dkim-atps=neutral; spf=pass (client-ip=2a00:1450:4864:20::42e; helo=mail-wr1-x42e.google.com; envelope-from=david.laight.linux@gmail.com; receiver=lists.ozlabs.org) smtp.mailfrom=gmail.com
Authentication-Results: lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: lists.ozlabs.org;
	dkim=pass (2048-bit key; unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=MJ+1a3xT;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=gmail.com (client-ip=2a00:1450:4864:20::42e; helo=mail-wr1-x42e.google.com; envelope-from=david.laight.linux@gmail.com; receiver=lists.ozlabs.org)
Received: from mail-wr1-x42e.google.com (mail-wr1-x42e.google.com [IPv6:2a00:1450:4864:20::42e])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jfY8y294Tz2xLf
	for <linuxppc-dev@lists.ozlabs.org>; Wed, 02 Dec 2026 20:57:53 +1100 (AEDT)
Received: by mail-wr1-x42e.google.com with SMTP id ffacd0b85a97d-490c3ae81d3so8167332f8f.2
        for <linuxppc-dev@lists.ozlabs.org>; Wed, 02 Dec 2026 01:57:53 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796205469; x=1796810269; darn=lists.ozlabs.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=6VGvhae/fl7pD/HYQcqE25t0PK/Fm/OSuGksc54BM4s=;
        b=MJ+1a3xTcmHg8l200xXjM79ZhokBRt98oYhbTPnsDVPYRSBvWnSPzzgMJbojZZMTWu
         w6zsiszPBCRSxLH4I2Nk9qAqzqysYu2iO1k72JDbMZGwMKSxpqOyTWLBuDmmj7lqMZCN
         szCR+pGHNTr4MlZXDrrlHl7AoKF8p3Qa9657x5+JwDHT/LUogLuLeOIYpS7UwqqJMMkR
         3/K9GTbJKXaJmEp4O7lsq9i1O8PHDQ8Va9WgCGMFsQBNEX8ILxwiNqbcNog7EzosRydf
         Ww9OkwijhKdlzi7PZavvpbMlRVs2ucjOrWALRubFZeqhzsznBQ8yBHhZPJJ1os0o8v/K
         hTTQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796205469; x=1796810269;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=6VGvhae/fl7pD/HYQcqE25t0PK/Fm/OSuGksc54BM4s=;
        b=l+2WznFOxlr1EqBCzSqY3xrW0WglXPCo4d6fbQr+RRMOX8SBBYADl56QlP7kYbWKHl
         xVR8peycFSV4KWARCT8GrPttD3KZQ5Qw+ddXhz4Z50UfcBlKTBAnaWu2FjVdsSc9AMDm
         lzpbRe2418yxKPqWkOUw7Fu9GGsw8OIUkDXvtgVucp8G+t3WcrDrlMMmPB7XwkEI23EQ
         VtfMAiXdToV9zKQdAEZY4qN/s8S8bzCMe37Vlx3C+gIp7l0ci/La0Ds9Bq/u/Zao/IIe
         KPmKo1Yd01ksWMz0sDIDgOwrnKphkFEDEi/Yt1i1tZzryDwRgPLfF65GSr7TLuU8NB5i
         nLCA==
X-Forwarded-Encrypted: i=1; AL+hErFC7VCwOmE6lLgMYC8LAXLNoW62X2EoII/YZeur4urcdZIIAfGVSd3JytnqsE95HrMLYMN2lBlIAMuMEUI=@lists.ozlabs.org
X-Gm-Message-State: APuU4Z9A5rIhkHpYmVF7Pipr85vrsqf5dqSlz/4uJEOuwj7+80qrMQxv
	izmwP4J7eQyXhNAN7nIgYiDZKof4aMFNhcTeVBFkyeITyMelNOeoNTUB
X-Gm-Gg: AZFdTZcDzOaF9zSaDH8uc6teQ9GJtzvaKR9xt/QH2Nyx3WBzQrAOZIHqIMOg++d+lg4
	qfq2inh4X7OCZ+6lIDUn8kzKZbyONYRN8nwMV7GGwmHdBkBAkIsTZ+ZczScnKhl+H53uIBhAGoa
	79bG2texE5AEI0UivqRpvwH0Bj3ODc9JL0N24n5ZTVF7dXom6SW2TAKjz0YkFE2i07pgS/PExuG
	KlBIcswhKIKG6pAR1v2/F6XtgNDsYk/3LrjeJUUX4wxlHT7hXLDGyru3ew6Mq2okmn/W783+Yem
	/rMTwfOq28/0LQzqvU8GcfJ7BH7plpYDOaXfQ0EaDPHWhhLzaqHmXakSFRBShbTtR0M18T1gyed
	EmASD3gqEiIrNSEi63BPBkOmKSe9jqcirEo3ymX76844XPWdFH2guH+DMZRb+CHeqyOZsc2cdTB
	OmmNK50zDM0A3HdgepU7tegUXNJ+GlUHFez4M2jjY+atmymUhaY7Lhqjz9Gd18HlDGgivAS4UCt
	toZZgz/HfZWtEFHEhZbY7O8csk7PFc5AHlKd7lu3oYLhuaXsllCdSCEs+fVVlqWrUyQDxYWc3r3
	A6TWpkJq7nyJzPwQHkY28p2gY1M1tnFg3WuphdYIBeJA7quGAXznYPw3NBeswpeo
X-Received: by 2002:a05:6000:27c9:10b0:4af:7577:65b2 with SMTP id ffacd0b85a97d-4cb978d597cmr4161190f8f.52.1796205469299;
        Wed, 02 Dec 2026 01:57:49 -0800 (PST)
Received: from pumpkin (82-69-66-36.dsl.in-addr.zen.co.uk. [82.69.66.36])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ab6ae2dd55sm74325985f8f.30.2026.12.02.01.57.48
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 02 Dec 2026 01:57:48 -0800 (PST)
Date: Wed, 2 Dec 2026 09:57:47 +0000
From: David Laight <david.laight.linux@gmail.com>
To: "Christophe Leroy (CS GROUP)" <chleroy@kernel.org>
Cc: "Nysal Jan K.A." <nysal@linux.ibm.com>, linuxppc-dev@lists.ozlabs.org,
 Jeevitha Palanisamy <jeevitha@linux.ibm.com>, Madhavan Srinivasan
 <maddy@linux.ibm.com>, Michael Ellerman <mpe@ellerman.id.au>, Nicholas
 Piggin <npiggin@gmail.com>, "Ritesh Harjani (IBM)" <ritesh.list@gmail.com>,
 Shrikanth Hegde <sshegde@linux.ibm.com>, Nathan Chancellor
 <nathan@kernel.org>, Nick Desaulniers <ndesaulniers@google.com>, Bill
 Wendling <morbo@google.com>, Justin Stitt <justinstitt@google.com>, Andrew
 Morton <akpm@linux-foundation.org>, "David Hildenbrand (Arm)"
 <david@kernel.org>, Ryan Roberts <ryan.roberts@arm.com>, Andreas Larsson
 <andreas@gaisler.com>, Usama Arif <usama.arif@linux.dev>, Kevin Brodsky
 <kevin.brodsky@arm.com>, "Kiryl Shutsemau (Meta)" <kas@kernel.org>,
 linux-kernel@vger.kernel.org, llvm@lists.linux.dev
Subject: Re: [PATCH 1/3] powerpc: Add support for 128-bit cmpxchg
Message-ID: <20261202095747.0009eb79@pumpkin>
In-Reply-To: <82516881-5ffa-40f6-9d6a-549fcbb0ab00@kernel.org>
References: <20261125174035.1412724-1-nysal@linux.ibm.com>
	<20261125174035.1412724-2-nysal@linux.ibm.com>
	<82516881-5ffa-40f6-9d6a-549fcbb0ab00@kernel.org>
X-Mailer: Claws Mail 4.1.1 (GTK 3.24.38; arm-unknown-linux-gnueabihf)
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
X-Spam-Status: No, score=-4.3 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_SANE_2 autolearn=no autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Mon, 30 Nov 2026 18:58:11 +0100
"Christophe Leroy (CS GROUP)" <chleroy@kernel.org> wrote:

> Why a memory clobber ? Is it to get a barrier ? Otherwise I see no 
> direct hidden memory modification in the sequence.

I found something horrid during testing:
The compiler (gcc) will spill the value of a memory operand to stack.
So:
long f(long *p)
{
    register long x asm("r3");

    asm( "opcode %[x],%[p]" : [x] "=&r" (x) : [p] "m" (*p));
    return x;
}
compiles to:
f:
        ld 9,0(3)
        std 9,-16(1)
        ori 2,2,0
        opcode 3,-16(1)
        blr
That really isn't what was intended.
(I suspect it can also to the same for an output.)
The only way I can see to avoid that is to explicitly pass the address
in a register and use a memory clobber.

I wonder how much asm assumes a "m" operand references the
'obvious' memory area.

I'm not sure what the 'ori 2,2,0' is for.
I also tried casting the pointer to a struct with a 'char x[]'
member - that generated an ICE when it tried to copy it.
Using volatile makes no difference.

David


